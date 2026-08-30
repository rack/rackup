# frozen_string_literal: true

# Released under the MIT License.
# Copyright, 2026, by Oskar Eichler.

require_relative 'helper'
require_relative '../lib/rackup/handler/cgi'

describe Rackup::Handler::CGI do
  it 'writes string and array response header values' do
    output = StringIO.new
    original_stdout = $stdout
    $stdout = output

    Rackup::Handler::CGI.send_headers(
      200,
      'vary' => "accept\norigin",
      'set-cookie' => ['session=one', 'session=two']
    )

    output.string.must_equal(
      "Status: 200\r\n" \
      "vary: accept\r\n" \
      "vary: origin\r\n" \
      "set-cookie: session=one\r\n" \
      "set-cookie: session=two\r\n\r\n"
    )
  ensure
    $stdout = original_stdout
  end
end
