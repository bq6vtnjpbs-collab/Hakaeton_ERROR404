require "open3"
class ProcessDocumentJob < ApplicationJob
  queue_as :default

  def perform(document)
    document.file.open do |file|
      # stdout - то, что скрипт напечатал (JSON), tatus - завершился ли скрипт успешно
      stdout, status = Open3.capture2(ENV.fetch("PYTHON_BIN"), Rails.root.join("lib/ocr/extract.py").to_s, file.path)

      if status.success?
        document.update!(JSON.parse(stdout))
        document.evaluate
      else
        document.update!(status: "pending_review")
      end
    end
  end
end