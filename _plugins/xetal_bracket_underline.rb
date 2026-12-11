# X_eTaL draws a bracket function's brackets underlined: (̲ ... )̲, a bracket
# followed by U+0332 COMBINING LOW LINE. JuliaMono places that mark under a
# letter (r̲ange) but not under a bracket: browsers draw it under the next
# character, so (̲1 reads as (1_ and )̲ p̲rint! as )_p̲rint!. Draw the bracket's
# underline with CSS instead (.xul in assets/main.scss), on the built page only;
# the post source keeps the form `xetal render` prints.
module Jekyll
  module XetalBracketUnderline
    PATTERN = /([(){}\[\]])̲/

    def self.apply(doc)
      # HTML pages only: in search.json or the feed, the span's quotes would
      # break the JSON or XML (search broke this way, 2026-12-09 to 12-10).
      return unless doc.respond_to?(:output_ext) && doc.output_ext == ".html"
      out = doc.output
      return unless out&.include?("̲")
      doc.output = out.gsub(PATTERN, '<span class="xul">\1</span>')
    end
  end
end

Jekyll::Hooks.register [:posts, :pages, :documents], :post_render do |doc|
  Jekyll::XetalBracketUnderline.apply(doc)
end
