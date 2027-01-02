require 'securerandom'

Shindo.tests('Fog::Storage[:aws] | copy requests', ["aws"]) do

  @directory = Fog::Storage[:aws].directories.create(:key => uniq_id('fogmultipartcopytests'))
  @large_data = SecureRandom.hex * 600000
  @large_blob = Fog::Storage[:aws].put_object(@directory.identity, 'large_object', @large_data)

  tests('copies an empty object') do
    Fog::Storage[:aws].put_object(@directory.identity, 'empty_object', '')

    file = Fog::Storage[:aws].directories.new(key: @directory.identity).files.get('empty_object')
    file.multipart_chunk_size = Fog::AWS::Storage::File::MIN_MULTIPART_CHUNK_SIZE

    tests("#copy_object('#{@directory.identity}', 'empty_copied_object'").succeeds do
      file.copy(@directory.identity, 'empty_copied_object')
    end

    copied = Fog::Storage[:aws].directories.new(key: @directory.identity).files.get('empty_copied_object')
    test("copied is the same") { copied.body == file.body }
  end

  tests('copies a small object') do
    Fog::Storage[:aws].put_object(@directory.identity, 'fog_object', lorem_file)

    file = Fog::Storage[:aws].directories.new(key: @directory.identity).files.get('fog_object')

    tests("#copy_object('#{@directory.identity}', 'copied_object'").succeeds do
      file.copy(@directory.identity, 'copied_object')
    end

    copied = Fog::Storage[:aws].directories.new(key: @directory.identity).files.get('copied_object')
    test("copied is the same") { copied.body == file.body }
  end

  tests('copies a file needing a single part') do
    data = '*' * Fog::AWS::Storage::File::MIN_MULTIPART_CHUNK_SIZE
    Fog::Storage[:aws].put_object(@directory.identity, '1_part_object', data)

    file = Fog::Storage[:aws].directories.new(key: @directory.identity).files.get('1_part_object')
    file.multipart_chunk_size = Fog::AWS::Storage::File::MIN_MULTIPART_CHUNK_SIZE

    tests("#copy_object('#{@directory.identity}', '1_part_copied_object'").succeeds do
      file.copy(@directory.identity, '1_part_copied_object')
    end

    copied = Fog::Storage[:aws].directories.new(key: @directory.identity).files.get('1_part_copied_object')
    test("copied is the same") { copied.body == file.body }
  end

  tests('copies a file with many parts') do
    file = Fog::Storage[:aws].directories.new(key: @directory.identity).files.get('large_object')
    file.multipart_chunk_size = Fog::AWS::Storage::File::MIN_MULTIPART_CHUNK_SIZE

    tests("#copy_object('#{@directory.identity}', 'large_copied_object'").succeeds do
      file.copy(@directory.identity, 'large_copied_object')
    end

    copied = Fog::Storage[:aws].directories.new(key: @directory.identity).files.get('large_copied_object')

    test("concurrency defaults to 1") { file.concurrency == 1 }
    test("copied is the same") { copied.body == file.body }
  end

  tests('copies a file with many parts with 10 threads') do
    file = Fog::Storage[:aws].directories.new(key: @directory.identity).files.get('large_object')
    file.multipart_chunk_size = Fog::AWS::Storage::File::MIN_MULTIPART_CHUNK_SIZE
    file.concurrency = 10

    test("concurrency is set to 10") { file.concurrency == 10 }

    tests("#copy_object('#{@directory.identity}', 'copied_object_with_10_threads'").succeeds do
      file.copy(@directory.identity, 'copied_object_with_10_threads')
    end

    copied = Fog::Storage[:aws].directories.new(key: @directory.identity).files.get('copied_object_with_10_threads')

    test("copied is the same") { copied.body == file.body }
  end

  tests('splits an object into ranges no larger than the chunk size') do
    max = Fog::AWS::Storage::MAX_SINGLE_PUT_SIZE

    def copy_ranges(content_length, chunk_size)
      file = @directory.files.new(:key => 'an_object', :content_length => content_length)
      file.multipart_chunk_size = chunk_size
      file.send(:create_part_list, {}).map { |part| part.upload_options['x-amz-copy-source-range'] }
    end

    tests('exactly one chunk').returns(["bytes=0-#{max - 1}"]) do
      copy_ranges(max, max)
    end

    tests('one byte over a chunk').returns(["bytes=0-#{max - 1}", "bytes=#{max}-#{max}"]) do
      copy_ranges(max + 1, max)
    end

    tests('two and a half chunks').returns([
      "bytes=0-#{max - 1}",
      "bytes=#{max}-#{2 * max - 1}",
      "bytes=#{2 * max}-#{2 * max + max / 2 - 1}"
    ]) do
      copy_ranges(2 * max + max / 2, max)
    end
  end

  tests('takes the concurrency from the connection') do
    def storage_with(options)
      Fog::Storage.new({
        :provider => 'AWS',
        :aws_access_key_id => '123',
        :aws_secret_access_key => 'abc',
        :region => 'us-east-1'
      }.merge(options))
    end

    def file_of(storage)
      storage.directories.new(:key => 'fogmultipartcopyconcurrency').files.new(:key => 'an_object')
    end

    test("defaults to 1") { file_of(storage_with({})).concurrency == 1 }

    test("is the connection's copy_concurrency") { file_of(storage_with(:copy_concurrency => 10)).concurrency == 10 }

    test("is what the file was given, if any") do
      file = file_of(storage_with(:copy_concurrency => 10))
      file.concurrency = 3
      file.concurrency == 3
    end

    raises(ArgumentError, 'when the connection is given a copy_concurrency below 1') do
      storage_with(:copy_concurrency => 0)
    end
  end

  tests('copies an object with unknown headers') do
    file = Fog::Storage[:aws].directories.new(key: @directory.identity).files.get('large_object')
    file.multipart_chunk_size = Fog::AWS::Storage::File::MIN_MULTIPART_CHUNK_SIZE
    file.concurrency = 10

    tests("#copy_object('#{@directory.identity}', 'copied_object'").succeeds do
      file.copy(@directory.identity, 'copied_object', { unknown: 1 } )
    end

    copied = Fog::Storage[:aws].directories.new(key: @directory.identity).files.get('copied_object')
    test("copied is the same") { copied.body == file.body }
  end
end
