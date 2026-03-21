{ ... }:

{
  home.file.".config/yazi/tmtheme.xml".text = ''
    <?xml version="1.0" encoding="UTF-8"?>
    <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">

    <!-- 
    # very dark gray:         #282828 Background [x]
    # muted brown gray:       #3c3836 Caret, Comment [x]
    # warm beige:             #ebdbb2 Foreground, Selection, Variable, Object Property, Arrows, Separator [x]
    # dark charcoal gray:     #282828 Line Highlight, Invisibles, Selection Background [x]
    # olive green:            #a9b665 String [x]
    # soft pinkish red:       #ea6962 Separator punctuation [x]
    # muted pink:             #d3869b Constant values [x]
    # pale olive:             #a9b665 Other variable object, Operator [x]
    # golden amber:           #d8a657 Other variable class, Library types [x]
    # strong red:             #ea6962 Keyword, Storage, Tag name, Invalid, Diff deleted [x]
    # sage green:             #a9b665 Function name, Template string element, Tag attribute [x]
    # vivid orange:	      #e78a4e Function argument, Invalid deprecated [x]
    # blue-green:	      #89b482 Inherited class, Special operator [x]
    # deep crimson red:       #ea6962 SublimeLinter error marker [x]
    # bright golden yellow:   #d8a657 SublimeLinter warning, Diff changed [x]
    # pure white:	      #ffffff SublimeLinter gutter mark [x]
    # vibrant green:          #a9b665 Diff inserted [x]
    # yellow-green:	      #b8bb26 Class name [x]

    # [Gruvbox]
    # gray:   #928374
    # red:    #fb4934
    # green:  #b8bb26
    # yellow: #fabd2f
    # blue:   #83a598
    # purple: #38369b
    # aqua:   #8ec07c
    # orange: #fe8019
    # bg0:    #282828
    # bg1:    #3c3836
    # bg2:    #504945
    # bg3:    #666c54
    # fg0:    #fbf1c7
    # fg1:    #ebdbb2

    # [Gruvbox Material]
    # red:    #ea6962
    # green:  #a9b665
    # yellow: #d8a657
    # blue:   #7daea3
    # purple: #d3869b
    # aqua:   #89b482
    # orange: #e78a4e
    # bg0:    #1d2021
    # bg1:    #282828
    # bg2:    #282828
    # bg3:    #3c3836
    # fg0:    #d4be98
    # fg1:    #ddc7a1
    -->

    <plist version="1.0">
    <dict>
      <key>name</key>
      <string>material_gruvbox</string>
      <key>settings</key>
      <array>
        <dict>
          <key>settings</key>
          <dict>
            <key>background</key>
            <string>#1d2021</string>
            <key>caret</key>
            <string>#3c3836</string>
            <key>foreground</key>
            <string>#ebdbb2</string>
            <key>invisibles</key>
            <string>#282828</string>
            <key>lineHighlight</key>
            <string>#282828</string>
            <key>selection</key>
            <string>#282828</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>Comment</string>
          <key>scope</key>
          <string>comment</string>
          <key>settings</key>
          <dict>
            <key>foreground</key>
            <string>#3c3836</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>String</string>
          <key>scope</key>
          <string>string</string>
          <key>settings</key>
          <dict>
            <key>foreground</key>
            <string>#a9b665</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>Separator</string>
          <key>scope</key>
          <string>punctuation.separator.key-value</string>
          <key>settings</key>
          <dict>
            <key>foreground</key>
            <string>#ea6962</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>Constant</string>
          <key>scope</key>
          <string>constant</string>
          <key>settings</key>
          <dict>
            <key>foreground</key>
            <string>#d3869b</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>Variable</string>
          <key>scope</key>
          <string>variable</string>
          <key>settings</key>
          <dict>
            <key>foreground</key>
            <string>#ebdbb2</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>Other variable objct</string>
          <key>scope</key>
          <string>variable.other.object</string>
          <key>settings</key>
          <dict>
            <key>foreground</key>
            <string>#d8a657</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>Other variable class</string>
          <key>scope</key>
          <string>variable.other.class, variable.other.constant</string>
          <key>settings</key>
          <dict>
            <key>foreground</key>
            <string>#d8a657</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>Object property</string>
          <key>scope</key>
          <string>meta.property.object, entity.name.tag</string>
          <key>settings</key>
          <dict>
            <key>foreground</key>
            <string>#ebdbb2</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>Arrows</string>
          <key>scope</key>
          <string>meta.function, meta.function.static.arrow, meta.function.arrow</string>
          <key>settings</key>
          <dict>
            <key>foreground</key>
            <string>#ebdbb2</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>Keyword</string>
          <key>scope</key>
          <string>keyword, string.regexp punctuation.definition</string>
          <key>settings</key>
          <dict>
            <key>foreground</key>
            <string>#ea6962</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>Storage</string>
          <key>scope</key>
          <string>storage, storage.type</string>
          <key>settings</key>
          <dict>
            <key>foreground</key>
            <string>#ea6962</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>Inline link</string>
          <key>scope</key>
          <string>markup.underline.link</string>
          <key>settings</key>
          <dict>
            <key>foreground</key>
            <string>#ea6962</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>Class name</string>
          <key>scope</key>
          <string>entity.name.class, entity.name.type.class</string>
          <key>settings</key>
          <dict>
            <key>foreground</key>
            <string>#fabd2f</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>Inherited class</string>
          <key>scope</key>
          <string>entity.other.inherited-class, tag.decorator, tag.decorator entity.name.tag</string>
          <key>settings</key>
          <dict>
            <key>foreground</key>
            <string>#89b482</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>Function name</string>
          <key>scope</key>
          <string>entity.name.function, meta.function entity.name.function</string>
          <key>settings</key>
          <dict>
            <key>foreground</key>
            <string>#d8a657</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>Function argument</string>
          <key>scope</key>
          <string>variable.parameter, meta.function storage.type</string>
          <key>settings</key>
          <dict>
            <key>foreground</key>
            <string>#ea6962</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>Tag name</string>
          <key>scope</key>
          <string>entity.name.tag</string>
          <key>settings</key>
          <dict>
            <key>foreground</key>
            <string>#ea6962</string>
            <key>fontStyle</key>
            <string> italic  </string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>Tag attribute</string>
          <key>scope</key>
          <string>entity.other.attribute-name</string>
          <key>settings</key>
          <dict>
            <key>foreground</key>
            <string>#ddc7a1</string>
            <key>fontStyle</key>
            <string> italic</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>Library class/type</string>
          <key>scope</key>
          <string>support.type, support.class, support.function, variable.language, support.constant, string.regexp keyword.control</string>
          <key>settings</key>
          <dict>
            <key>foreground</key>
            <string>#7daea3</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>Template string element</string>
          <key>scope</key>
          <string>punctuation.template-string.element, string.regexp punctuation.definition.group, constant.character.escape</string>
          <key>settings</key>
          <dict>
            <key>foreground</key>
            <string>#a9b665</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>Invalid</string>
          <key>scope</key>
          <string>invalid</string>
          <key>settings</key>
          <dict>
            <key>background</key>
            <string>#ea6962</string>
            <key>fontStyle</key>
            <string />
            <key>foreground</key>
            <string>#F8F8F0</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>Invalid deprecated</string>
          <key>scope</key>
          <string>invalid.deprecated</string>
          <key>settings</key>
          <dict>
            <key>background</key>
            <string>#e78a4e</string>
            <key>foreground</key>
            <string>#F8F8F0</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>Operator</string>
          <key>scope</key>
          <string>keyword.operator, keyword.operator.logical, meta.property-name, meta.brace, punctuation.definition.parameters.begin, punctuation.definition.parameters.end, keyword.other.parenthesis</string>
          <key>settings</key>
          <dict>
            <key>foreground</key>
            <string>#ebdbb2</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>Special operator</string>
          <key>scope</key>
          <string>keyword.operator.ternary</string>
          <key>settings</key>
          <dict>
            <key>foreground</key>
            <string>#89b482</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>Separator</string>
          <key>scope</key>
          <string>punctuation.separator.parameter</string>
          <key>settings</key>
          <dict>
            <key>foreground</key>
            <string>#ebdbb2</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>Module</string>
          <key>scope</key>
          <string>keyword.operator.module</string>
          <key>settings</key>
          <dict>
            <key>foreground</key>
            <string>#ea6962</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>SublimeLinter Error</string>
          <key>scope</key>
          <string>sublimelinter.mark.error</string>
          <key>settings</key>
          <dict>
              <key>foreground</key>
              <string>#ea6962</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>SublimeLinter Warning</string>
          <key>scope</key>
          <string>sublimelinter.mark.warning</string>
          <key>settings</key>
          <dict>
              <key>foreground</key>
              <string>#d8a657</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>SublimeLinter Gutter Mark</string>
          <key>scope</key>
          <string>sublimelinter.gutter-mark</string>
          <key>settings</key>
          <dict>
              <key>foreground</key>
              <string>#ffffff</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>Diff inserted</string>
          <key>scope</key>
          <string>markup.inserted</string>
          <key>settings</key>
          <dict>
            <key>foreground</key>
            <string>#a9b665</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>Diff changed</string>
          <key>scope</key>
          <string>markup.changed</string>
          <key>settings</key>
          <dict>
            <key>foreground</key>
            <string>#d8a657</string>
          </dict>
        </dict>
        <dict>
          <key>name</key>
          <string>Diff deleted</string>
          <key>scope</key>
          <string>markup.deleted</string>
          <key>settings</key>
          <dict>
            <key>foreground</key>
            <string>#ea6962</string>
          </dict>
        </dict>
      </array>
      <key>uuid</key>
      <string>D8D5E82E-3D5B-46B5-B38E-8C841C21347D</string>
      <key>colorSpaceName</key>
      <string>sRGB</string>
    </dict>
    </plist>
  '';
}
