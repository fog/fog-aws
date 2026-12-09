# encoding: utf-8

Shindo.tests('AWS | signed_params', ['aws']) do
  returns(Fog::AWS.escape("'Stöp!' said Fred_-~./")) { '%27St%C3%B6p%21%27%20said%20Fred_-~.%2F' }

  tests('Unicode characters should be escaped') do
    unicode = ['00E9'.to_i(16)].pack('U*')
    escaped = '%C3%A9'
    returns(escaped) { Fog::AWS.escape(unicode) }
  end

  tests('matches the previous implementation') do
    legacy_escape = lambda do |string|
      string.gsub(/([^a-zA-Z0-9_.\-~]+)/) {
        "%" + $1.unpack("H2" * $1.bytesize).join("%").upcase
      }
    end

    token = Base64.strict_encode64(Array.new(700) { |i| (i * 37 + 11) % 256 }.pack('C*'))

    {
      'empty string' => '',
      'unreserved text' => 'abcXYZ019_.-',
      'tilde' => '~',
      'spaces' => 'a b  c ',
      'plus, slash and equals' => '+/=',
      'session token' => token,
      'slash-heavy path' => '/a/b//c/d/',
      'non-ASCII' => 'æøå',
      'emoji' => "a\u{1F600}b"
    }.each do |name, input|
      returns(legacy_escape.call(input), name) { Fog::AWS.escape(input) }
    end

    returns(Encoding::UTF_8) { Fog::AWS.escape('æøå').encoding }
  end

  tests('Unicode characters with combining marks should be escaped') do
    unicode = ['0065'.to_i(16), '0301'.to_i(16)].pack('U*')
    escaped = 'e%CC%81'
    returns(escaped) { Fog::AWS.escape(unicode) }
  end
end
