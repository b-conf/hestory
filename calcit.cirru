
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:init-fn 'app.main/main!) (:mode :js) (:reload-fn 'app.main/reload!) (:target :browser)
      :feature-policy $ {} $ :js-ffi :error
      :modules $ [] |respo.calcit/ |respo-ui.calcit/ |respo-markdown.calcit/ |reel.calcit/ |respo-feather.calcit/ |js-ffi/
      :type-slots $ {} $ :dispatch-op 'app.schema/Op
  :files $ {}
    'app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'AudioNodeHost $ %{} 'CodeEntry
          :code $ quote $ deftrait AudioNodeHost
            .remove! $ Fn app.comp.container/AudioNodeHost $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :remove! |remove
          :schema $ quote Trait
        'AudioNodeListHost $ %{} 'CodeEntry
          :code $ quote $ deftrait AudioNodeListHost
            .for-each! $ Fn app.comp.container/AudioNodeListHost
              Fn app.comp.container/AudioNodeHost Number app.comp.container/AudioNodeListHost $ -> Unit
              -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :for-each! |forEach
          :schema $ quote Trait
        'InputKeyboardEventHost $ %{} 'CodeEntry
          :code $ quote $ deftrait InputKeyboardEventHost (:key 'String)
            :target $ JsNullish js-ffi.browser/DomInputHost
            .prevent-default! $ Fn app.comp.container/InputKeyboardEventHost $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :prevent-default! |preventDefault
          :schema $ quote Trait
        'ReplaceValue $ %{} 'CodeEntry
          :code $ quote $ defunion ReplaceValue String
            Fn String Number String $ -> String
          :schema $ quote UnionDef
        'ScrollChildHost $ %{} 'CodeEntry
          :code $ quote $ deftrait ScrollChildHost
            .scroll-into-view! $ Fn app.comp.container/ScrollChildHost $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :scroll-into-view! |scrollIntoView
          :schema $ quote Trait
        'ScrollTargetHost $ %{} 'CodeEntry
          :code $ quote $ deftrait ScrollTargetHost
            :lastElementChild $ JsNullish app.comp.container/ScrollChildHost
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'SpeechUtteranceHost $ %{} 'CodeEntry
          :code $ quote $ deftrait SpeechUtteranceHost (:lang 'String) (:rate 'Number)
            :voice $ JsNullish app.comp.container/SpeechVoiceHost
            :on-end $ JsNullish $ Fn JsObject (-> Unit)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} (:lang |lang) (:on-end |onend) (:rate |rate) (:voice |voice)
            :writable $ #{} :lang :on-end :rate :voice
          :schema $ quote Trait
        'SpeechVoiceHost $ %{} 'CodeEntry
          :code $ quote $ deftrait SpeechVoiceHost (:lang 'String)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :lang |lang
          :schema $ quote Trait
        'SpeechVoiceListHost $ %{} 'CodeEntry
          :code $ quote $ deftrait SpeechVoiceListHost
            .filter $ Fn app.comp.container/SpeechVoiceListHost
              Fn app.comp.container/SpeechVoiceHost Number app.comp.container/SpeechVoiceListHost $ -> Bool
              -> app.comp.container/SpeechVoiceListHost
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :filter |filter
          :schema $ quote Trait
        'at-pattern $ %{} 'CodeEntry
          :code $ quote $ defn at-pattern () (calcit.js/new js/RegExp |@)
          :schema $ quote $ Fn (-> JsObject) (:features :js-ffi)
        'comp-avatar $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-avatar (label)
            [] (effect-render-icon label)
              div $ {} $ :class-name style-avatar
          :schema $ quote $ Fn String (-> respo.schema/Component)
        'comp-container $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-container (reel on-control)
            let
                store $ :store reel
                states $ :states store
                cursor $ decode-map-as
                  .unwrap-or (get states :cursor) ([])
                  List respo.schema/CoordKey
                state $ decode-map-as
                  .unwrap-or (get states :data) (app.schema/VoiceState :content | :voice? false)
                  , app.schema/VoiceState
                voice? $ :voice? state
                messages $ :messages store
              div
                {}
                  :class-name $ str-spaced css/global css/fullscreen css/row
                  :style $ {} (:background-color :white) (:font-size 16)
                div
                  {} (:class-name css/column)
                    :style $ {} (:width |28%)
                      :background-color $ hsl 0 0 94
                  memof1-call-unary comp-menu voice?
                  div
                    {} (:class-name css/row-parted)
                      :style $ {} (:padding "|0 8px") (:user-select :none)
                    a $ {} (:href |https://github.com/b-conf/hestory) (:target |_blank) (:inner-text "|源码查看 GitHub.")
                      :style $ {} $ :font-size 14
                    span $ {} (:inner-text |Voice)
                      :style $ {} (:cursor :pointer) (:font-family ui/font-fancy)
                        :color $ if voice? (hsl 240 60 60) (hsl 0 0 80)
                      :on-click $ fn (e d!)
                        fn-type $ Fn respo.schema/RespoEvent
                          Fn app.schema/Op $ -> Unit
                          -> Unit
                        d! $ app.schema/Op :states cursor $ assoc state :voice? (not voice?)
                div
                  {} $ :class-name $ str-spaced css/expand css/column
                  memof1-call-nullary comp-header
                  comp-messages messages
                  memof1-call-unary comp-input $ >> states :input
                  if dev?
                    Some $ comp-typed-reel (>> states :reel) reel ({}) on-control
                    , None
          :schema $ quote $ Fn (reel.typed/State app.schema/Op app.schema/Store)
            Fn reel.typed/Control (-> Unit) (:features :io :state)
            -> respo.schema/Component
            :features :io :state
        'comp-header $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-header ()
            div
              {} $ :class-name $ str-spaced css/row-parted style-header
              span $ {}
              span
                {} $ :on-click $ fn (e d!)
                  fn-type $ Fn respo.schema/RespoEvent
                    Fn app.schema/Op $ -> Unit
                    -> Unit
                    :features :js-ffi
                  js/document.body.requestFullscreen
                  , &unit
                <> |Hestory $ {} $ :font-family ui/font-fancy
              comp-icon :trash
                {} (:font-size 20)
                  :color $ hsl 320 80 70
                  :line-height |20px
                  :vertical-align :middle
                  :cursor :pointer
                fn (e d!)
                  fn-type $ Fn respo.schema/RespoEvent
                    Fn app.schema/Op (-> Unit) (:features :io :state)
                    -> Unit
                    :features :io :js-ffi :state
                  d! $ app.schema/Op :clear
                  let
                      nodes $ js-cast (js/document.querySelectorAll |audio) 'app.comp.container/AudioNodeListHost
                    .for-each! nodes $ fn (node i a)
                      .remove! $ js-cast node 'app.comp.container/AudioNodeHost
                  js/window.speechSynthesis.cancel
                  , &unit
          :schema $ quote $ Fn (-> respo.schema/Component) (:features :js-ffi)
        'comp-input $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-input (states)
            let
                state-branch $ decode-map-as states $ Map Dynamic Dynamic
                cursor $ match (&map:get state-branch :cursor)
                  (:some v)
                    decode-map-as v $ List respo.schema/CoordKey
                  (:none) ([])
                state $ match (&map:get state-branch :data)
                  (:some v) (decode-map-as v app.schema/InputState)
                  (:none) (app.schema/InputState :content |)
                content $ :content state
              div
                {} $ :style $ .merge ui/row-middle
                  {} (:padding "|6px 10px")
                    :background-color $ hsl 0 0 97
                    :border-top $ str "|1px solid " $ hsl 0 0 90
                textarea $ {} (:value content) (:placeholder |Reply...)
                  :style $ .merge ui/textarea ui/expand $ {} (:height 40) (:line-height |24px) (:border :none)
                  :on-input $ fn (e d!)
                    fn-type $ Fn respo.schema/RespoEvent
                      Fn app.schema/Op $ -> Unit
                      -> Unit
                    d! $ app.schema/Op :states cursor $ assoc state :content
                      expect-string |input.value $ :value e
                  :autofocus true
                  :on-keydown $ fn (e d!)
                    fn-type $ Fn respo.schema/RespoEvent
                      Fn app.schema/Op $ -> Unit
                      -> Unit
                    let
                        event $ js-cast (:event e) 'app.comp.container/InputKeyboardEventHost
                        key $ .-key event
                      when (= |Enter key) (.prevent-default! event)
                        let
                            target $ .unwrap $ js-nullish->option (.-target event)
                          d! $ app.schema/Op :message $ app.schema/Message :author |Me :text
                            expect-string |input.target.value $ .-value target
                            , :code? false :floor None
                        d! $ app.schema/Op :states cursor $ assoc state :content |
                        scroll-view!
                    , &unit
          :schema $ quote $ Fn Branch (-> respo.schema/Component) (:generics Branch) (:features :js-ffi) (:open :decode)
        'comp-menu $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-menu (voice?)
            div
              {}
                :style $ {} (:padding "|16px 0") (:line-height |36px)
                :class-name css/expand
              list-> ({})
                -> reading-list $ map $ fn (info)
                  let
                      idx $ :idx info
                      title $ :title info
                      messages $ :messages info
                    [] idx $ div
                      {}
                        :class-name $ str-spaced css/row-middle |hover-item style-entry
                        :on-click $ fn (e d!)
                          fn-type $ Fn respo.schema/RespoEvent
                            Fn app.schema/Op $ -> Unit
                            -> Unit
                            :features :js-ffi
                          js/window.speechSynthesis.cancel
                          if voice? (read-content messages 0 d!) (swap-messages messages d!)
                      comp-icon :link
                        {} (:font-size 14)
                          :color $ hsl 230 70 70
                          :line-height |14px
                        , nil
                      space-x 2
                      <> (str idx) style-ep-no
                      space-x 8
                      <> title
                      space-x 8
                      <>
                        str $ .len messages
                        , style-message-count
              space-y 80
          :schema $ quote $ Fn Bool (-> respo.schema/Component) (:features :io :js-ffi)
        'comp-message $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-message (content)
            let
                author $ :author content
                floor-label $ match (:floor content)
                  (:some message-floor) (str message-floor)
                  (:none) |_
                code? $ :code? content
                text $ :text content
              div
                {} (:class-name css/row)
                  :style $ {} (:width |98%) (:padding "|4px 10px")
                comp-avatar author
                space-x 8
                div
                  {} $ :class-name css/flex
                  div
                    {} $ :class-name style-message-area
                    div
                      {} $ :class-name css/row-parted
                      <> author
                      <> (str |# floor-label) style-floor
                    div
                      {} $ :class-name style-message
                      if code?
                        pre
                          {} $ :class-name style-message-code
                          code ({})
                            <> $ trim text
                        div ({})
                          comp-md text $ {}
          :schema $ quote $ Fn app.schema/Message (-> respo.schema/Component) (:features :state)
        'comp-messages $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-messages (messages)
            div
              {} $ :class-name css/expand
              space-y 8
              list->
                {} $ :id |message-area
                map-indexed messages $ fn (idx message)
                  [] idx $ comp-message message
              if (empty? messages)
                Some $ div
                  {} (:class-name css/center)
                    :style $ {} $ :padding |40px
                  <> |Cleared. $ {} (:font-family ui/font-fancy) (:font-weight 500)
                    :color $ hsl 0 0 70
                    :font-style :italic
                , None
              space-y 80
          :schema $ quote $ Fn (List app.schema/Message) (-> respo.schema/Component) (:features :state)
        'decode-story-edn-text $ %{} 'CodeEntry
          :code $ quote $ defn decode-story-edn-text (text)
            match (edn:parse text)
              (:ok parsed) (app.schema/decode-story-edn parsed)
              (:err msg)
                raise $ str "|Failed to parse story EDN: " msg
          :schema $ quote $ Fn String (-> app.schema/Story)
        'effect-render-icon $ %{} 'CodeEntry
          :code $ quote $ defeffect effect-render-icon (label) (action el at?)
            match action
              :mount $ let
                  svg-ns |http://www.w3.org/2000/svg
                  svg $ js/document.createElementNS svg-ns |svg
                .!appendChild el svg
                jdenticon/update svg label
              :update $ let
                  svg $ .!querySelector el |svg
                jdenticon/update svg label
              _ &unit
          :schema $ quote $ Fn String (-> respo.schema/Effect) (:features :js-ffi)
        'js-replace $ %{} 'CodeEntry
          :code $ quote $ defn js-replace (text pattern replacement)
            expect-string "|String.replace result" $ match replacement
              (String literal) (.!replace text pattern literal)
              (Fn callback) (.!replace text pattern callback)
          :schema $ quote $ Fn String JsObject ReplaceValue (-> String) (:features :js-ffi)
        'load-story $ %{} 'CodeEntry
          :code $ quote $ defmacro load-story (path)
            quasiquote $ app.comp.container/decode-story-edn-text $ include-text ~path
          :schema $ quote $ Macro Syntax
            -> $ Expr app.schema/Story
        'load-toml-data $ %{} 'CodeEntry
          :code $ quote $ defn load-toml-data ()
            let
                parsed-js $
                  js-cast toml/parse $ Fn String $ -> JsObject
                  include-text |data/2020-08-12-template-stringify.toml
                json-text $
                  js-cast js/JSON.stringify $ Fn JsObject $ -> String
                  , parsed-js
              match (json:parse json-text)
                (:ok value) (app.schema/decode-story-json value)
                (:err msg)
                  raise $ str "|Failed to parse TOML story JSON: " msg
          :schema $ quote $ Fn (-> app.schema/Story) (:features :js-ffi)
        'memof1-call-nullary $ %{} 'CodeEntry
          :code $ quote $ defn memof1-call-nullary (f) (respo.memo/memo-comp-by :header f)
          :schema $ quote $ Fn
            Fn $ -> respo.schema/Component
            -> respo.schema/Component
            :features :state
        'memof1-call-unary $ %{} 'CodeEntry
          :code $ quote $ defn memof1-call-unary (f arg) (respo.memo/memo-comp-by :header f arg)
          :schema $ quote $ Fn
            Fn A (-> respo.schema/Component) (:features :io)
            , A (-> respo.schema/Component) (:generics A) (:features :io :state)
        'read-content $ %{} 'CodeEntry
          :code $ quote $ defn read-content (messages idx d!)
            when
              not $ empty? messages
              let
                  msg $ .unwrap $ first messages
                  text $ if (:code? msg) |Code $ :text msg
                  next! $ fn () $ read-content (rest messages) (inc idx) d!
                d! $ app.schema/Op :message $ assoc msg :floor (Some idx)
                match api-target
                  |xunfei $
                    js-cast speakXunfei $ Fn String
                      Fn (-> Unit) (:features :io :js-ffi)
                      -> Unit
                    santinize-voice text
                    , next!
                  |azure $
                    js-cast synthesizeAzureSpeech $ Fn String String
                      Fn $ -> Unit
                      Fn (-> Unit) (:features :io :js-ffi)
                      -> Unit
                    santinize-voice text
                    .unwrap-or (get-env |azure-key) |
                    fn () &unit
                    , next!
                  |audio $
                    js-cast requestAudioSpeech $ Fn String String
                      Fn (-> Unit) (:features :io :js-ffi)
                      -> Unit
                    .unwrap-or (get-env |audio-host) |
                    santinize-voice text
                    , next!
                  _ $ speech! (santinize-voice text) next!
                scroll-view!
            , &unit
          :schema $ quote $ Fn (List app.schema/Message) Number
            Fn app.schema/Op $ -> Unit
            -> Unit
            :features :io :js-ffi
        'reading-list $ %{} 'CodeEntry
          :code $ quote $ def reading-list
            [] (load-story |data/2019-08-15-serverless.cirru) (load-story |data/2019-07-22-http2-perf.cirru) (load-story |data/2019-07-10-deps-lock.cirru) (load-story |data/2019-07-02-yield-syntax.cirru) (load-story |data/2019-06-06-top-level-await.cirru) (load-story |data/2019-03-21-decorator-change.cirru) (load-story |data/2018-12-07-chrome-ie.cirru) (load-story |data/2018-11-19-private-field-problem.cirru) (load-toml-data) (load-story |data/2018-11-14-js-build-speed.cirru) (load-story |data/2018-11-06-web-comps-templates.cirru) (load-story |data/2018-11-06-svelte-proposal.cirru) (load-story |data/2018-11-01-react-hooks-internals.cirru) (load-story |data/2018-10-26-react-hooks-wonder.cirru) (load-story |data/2018-10-21-react-class-syntax.cirru) (load-story |data/2018-09-27-vue-ts.cirru) (load-story |data/2018-08-23-worker-dom.cirru)
              load-story |data/2018-07-21-algebraic-interrupts-early.cirru
              load-story |data/2018-08-10-write-book.cirru
              load-story |data/2018-08-18-babel-compile.cirru
              load-story |data/2018-07-13-vue-internals.cirru
              load-story |data/2018-07-04-babel-parser.cirru
              load-story |data/2018-06-15-vue-stars.cirru
              load-story |data/2018-05-11-layered-apis.cirru
              load-story |data/2018-07-23-demo.cirru
          :schema $ quote $ List app.schema/Story
        'santinize-voice $ %{} 'CodeEntry
          :code $ quote $ defn santinize-voice (text)
            js-replace
              js-replace text (at-pattern) "| at "
              url-pattern
              fn (target offset source)
                fn-type $ Fn String Number String $ -> String
                let
                    url $ js-cast (calcit.js/new js/URL target) 'js-ffi.shared/UrlHost
                    host $ .-host url
                    name $ expect-string "|String.replace result" $ .!replace host |www. |
                  str "| link to " name "| "
          :schema $ quote $ Fn String (-> String) (:features :js-ffi)
        'scroll-view! $ %{} 'CodeEntry
          :code $ quote $ defn scroll-view! ()
            js/setTimeout
              fn () $ let
                  target-raw $ js/document.querySelector |#message-area
                when (js-present? target-raw)
                  let
                      target $ js-cast target-raw 'app.comp.container/ScrollTargetHost
                      child-raw $ .-lastElementChild target
                    when (js-present? child-raw)
                      let
                          child $ js-cast child-raw 'app.comp.container/ScrollChildHost
                        .scroll-into-view! child
              , 100
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi)
        'speech! $ %{} 'CodeEntry
          :code $ quote $ defn speech! (text cb)
            let
                t $ js-cast (calcit.js/new js/window.SpeechSynthesisUtterance text) 'app.comp.container/SpeechUtteranceHost
              calcit.js/set! (.-lang t) |zh-cn
              calcit.js/set! (.-rate t) 1.2
              let
                  voices $ js/window.speechSynthesis.getVoices
                when (js-present? voices)
                  let
                      total $ js-ffi.contract/expect-number |voices.length $ js-ffi.contract/object-field |voices voices |length
                      selected $ loop
                          idx 0
                          matched 0
                        if (>= idx total) None $ let
                            voice-raw $ calcit.js/aget voices idx
                          if
                            and (js-present? voice-raw)
                              includes?
                                .-lang $ js-cast voice-raw 'app.comp.container/SpeechVoiceHost
                                , |zh
                            if (= matched 3)
                              Some $ js-cast voice-raw 'app.comp.container/SpeechVoiceHost
                              recur (inc idx) (inc matched)
                            recur (inc idx) matched
                    match selected
                      (:some voice)
                        calcit.js/set! (.-voice t) voice
                      (:none) (js/console.warn "|no voice:" voices)
              js/window.speechSynthesis.speak t
              calcit.js/set! (.-on-end t)
                fn (event)
                  fn-type $ Fn JsObject (-> Unit) (:features :js-ffi)
                  js/setTimeout cb 400
                  , &unit
            , &unit
          :schema $ quote $ Fn String
            Fn $ -> Unit
            -> Unit
            :features :js-ffi
        'style-avatar $ %{} 'CodeEntry
          :code $ quote $ defstyle style-avatar
            {} $ |& $ {} (:width 40) (:height 40)
              :border $ str "|1px solid " $ hsl 0 0 90
              :border-radius |2px
          :schema $ quote String
        'style-entry $ %{} 'CodeEntry
          :code $ quote $ defstyle style-entry
            {} $ |& $ {} (:cursor :pointer) (:padding "|0 8px")
          :schema $ quote String
        'style-ep-no $ %{} 'CodeEntry
          :code $ quote $ defstyle style-ep-no
            {} $ |& $ {}
              :color $ hsl 0 0 70
              :font-size 12
              :font-family ui/font-code
          :schema $ quote String
        'style-floor $ %{} 'CodeEntry
          :code $ quote $ defstyle style-floor
            {} $ |& $ {} (:font-size 10)
              :color $ hsl 0 0 80
              :font-family ui/font-code
          :schema $ quote String
        'style-header $ %{} 'CodeEntry
          :code $ quote $ defstyle style-header
            {} $ |& $ {} (:padding "|4px 6px") (:font-weight 300) (:font-size 16)
              :background-color $ hsl 0 0 97
              :border-bottom $ str "|1px solid " $ hsl 0 0 90
          :schema $ quote String
        'style-message $ %{} 'CodeEntry
          :code $ quote $ defstyle style-message
            {} $ |& $ {}
              :color $ hsl 0 0 40
              :font-size 16
              :line-height |24px
          :schema $ quote String
        'style-message-area $ %{} 'CodeEntry
          :code $ quote $ defstyle style-message-area
            {} $ |& $ {}
              :color $ hsl 0 0 70
              :font-size 12
              :line-height |18px
          :schema $ quote String
        'style-message-code $ %{} 'CodeEntry
          :code $ quote $ defstyle style-message-code
            {} $ |& $ {} (:font-size 14) (:margin 0) (:border-radius |4px)
              :border $ str "|1px solid " $ hsl 0 0 90
              :padding "|6px 8px"
          :schema $ quote String
        'style-message-count $ %{} 'CodeEntry
          :code $ quote $ defstyle style-message-count
            {} $ |& $ {} (:font-size 12)
              :background-color $ hsl 200 60 85
              :color :white
              :padding "|0px 5px"
              :border-radius |8px
              :line-height |16px
          :schema $ quote String
        'swap-messages $ %{} 'CodeEntry
          :code $ quote $ defn swap-messages (messages d!)
            d! $ app.schema/Op :swap-messages messages
          :schema $ quote $ Fn (List app.schema/Message)
            Fn app.schema/Op $ -> Unit
            -> Unit
        'url-pattern $ %{} 'CodeEntry
          :code $ quote $ defn url-pattern () (calcit.js/new js/RegExp |https?:[\w\d\/_#\.\=\?\-\%]+)
          :schema $ quote $ Fn (-> JsObject) (:features :js-ffi)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.container $ :require (respo-ui.core :as ui) (respo-ui.css :as css)
          respo.css :refer $ defstyle
          respo-ui.core :refer $ hsl
          respo.core :refer $ defcomp defeffect <> >> a div button textarea span input list-> create-element pre code
          respo.comp.space :refer $ space-x space-y
          respo-md.comp.md :refer $ comp-md
          app.config :refer $ dev? api-target
          |jdenticon :as jdenticon
          |../xunfei/sdk :refer $ speakXunfei
          |../assets/play-azure :refer $ synthesizeAzureSpeech
          |../assets/play-audio :refer $ requestAudioSpeech
          feather.core :refer $ comp-icon comp-i
          |toml :as toml
          js-ffi.contract :refer $ expect-string
          reel.comp.reel :refer $ comp-typed-reel
    'app.config $ %{} 'FileEntry
      :defs $ {}
        'api-target $ %{} 'CodeEntry
          :code $ quote $ def api-target
            .unwrap-or (get-env |api-target) |speech
          :schema $ quote String
        'dev? $ %{} 'CodeEntry
          :code $ quote $ def dev?
            = |dev $ .unwrap-or (get-env |mode) |dev
          :schema $ quote Bool
        'site $ %{} 'CodeEntry
          :code $ quote $ def site
            {} $ :storage-key |hestory
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.config
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*reel $ %{} 'CodeEntry
          :code $ quote $ defref *reel (typed/new-reel schema/store)
          :schema $ quote $ Ref (typed/State schema/Op schema/Store)
        'apply-op! $ %{} 'CodeEntry
          :code $ quote $ defn apply-op! (op)
            reset! *reel $ match op
              (reel.typed/Control control) (typed/apply-control updater @*reel control)
              (app.schema/Op action)
                typed/record-op updater @*reel action (generate-id!)
                  :timestamp $ date-now-snapshot
            when
              not $ js-nullish? js/globalThis.document
              render-app!
          :schema $ quote $ Fn schema/ResolvedOp (-> Unit) (:features :io :js-ffi :state)
        'dispatch! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch! (op)
            when
              and config/dev? $ match op
                (:states _cursor _state) false
                _ true
              js/console.log |Dispatch: op
            if
              = (Some schema/Op) (enum-definition op)
              apply-op! op
              raise "|Unknown UI event; reload after upgrading the application"
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :io :js-ffi :state)
        'main! $ %{} 'CodeEntry
          :code $ quote $ defn main! ()
            println "|Running mode:" $ if config/dev? |dev |release
            if config/dev? $ calcit.js/load-console-formatter!
            js/window.speechSynthesis.getVoices
            render-app!
            listen-devtools! |k on-control!
            js/window.addEventListener |beforeunload $ fn (event) (js/speechSynthesis.cancel)
            println "|App started."
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry
          :code $ quote $ defn mount-target ()
            narrow-element $ .unwrap $ query-selector |.app
          :ffi $ {} (:backend :js) (:target :browser)
          :schema $ quote $ Fn (-> respo.dom/DomElement) (:features :js-ffi)
        'on-control! $ %{} 'CodeEntry
          :code $ quote $ defn on-control! (control) (apply-op! control)
          :schema $ quote $ Fn typed/Control (-> Unit) (:features :io :state)
        'persist-storage! $ %{} 'CodeEntry
          :code $ quote $ defn persist-storage! ()
            js-ffi.browser/storage-set!
              .unwrap $ get config/site :storage-key
              format-cirru-edn $ :store @*reel
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi :state)
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (clear-cache!)
                reset! *reel $ typed/refresh updater @*reel schema/store
                render-app!
                (js-cast hud! (Fn String String (-> Unit)))
                  , |ok~ |Ok
              (js-cast hud! (Fn String JsObject (-> Unit)))
                , |error build-errors
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry
          :code $ quote $ defn render-app! ()
            with-memo-frame $ fn () $ render! (mount-target) (comp-container @*reel on-control!) dispatch!
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
        'repeat! $ %{} 'CodeEntry
          :code $ quote $ defn repeat! (duration cb)
            js/setTimeout
              fn () (cb)
                repeat! (* 1000 duration) cb
              * 1000 duration
            , &unit
          :schema $ quote $ Fn Number
            Fn $ -> Unit
            -> Unit
            :features :js-ffi
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.main $ :require
          respo.core :refer $ render! clear-cache!
          app.comp.container :refer $ comp-container
          app.updater :refer $ updater
          app.schema :as schema
          reel.util :refer $ listen-devtools!
          app.config :as config
          |./calcit.build-errors :default build-errors
          |bottom-tip :default hud!
          reel.typed :as typed
          js-ffi.shared :refer $ date-now-snapshot
          respo.ffi.browser :refer $ narrow-element
          js-ffi.browser :refer $ query-selector
          respo.memo :refer $ with-memo-frame
    'app.schema $ %{} 'FileEntry
      :defs $ {}
        'ControlState $ %{} 'CodeEntry
          :code $ quote $ defunion ControlState VoiceState InputState
          :schema $ quote UnionDef
        'InputState $ %{} 'CodeEntry
          :code $ quote $ defstruct InputState (:content String)
          :schema $ quote StructDef
        'Message $ %{} 'CodeEntry
          :code $ quote $ defstruct Message (:author String) (:text String) (:code? Bool)
            :floor $ Option Number
          :schema $ quote StructDef
        'Op $ %{} 'CodeEntry
          :code $ quote $ defenum Op
            :states (List respo.schema/CoordKey) app.schema/ControlState
            :message app.schema/Message
            :swap-messages $ List app.schema/Message
            :clear
            :hydrate-storage app.schema/Store
          :schema $ quote EnumDef
        'ResolvedOp $ %{} 'CodeEntry
          :code $ quote $ defunion ResolvedOp app.schema/Op reel.typed/Control
          :schema $ quote UnionDef
        'StateValue $ %{} 'CodeEntry
          :code $ quote $ defunion StateValue ControlState (List respo.schema/CoordKey) (Map respo.schema/CoordKey app.schema/StateValue)
          :schema $ quote UnionDef
        'Store $ %{} 'CodeEntry
          :code $ quote $ defstruct Store
            :states $ Map respo.schema/CoordKey app.schema/StateValue
            :messages $ List app.schema/Message
          :schema $ quote StructDef
        'Story $ %{} 'CodeEntry
          :code $ quote $ defstruct Story (:idx String) (:title String)
            :messages $ List app.schema/Message
          :schema $ quote StructDef
        'VoiceState $ %{} 'CodeEntry
          :code $ quote $ defstruct VoiceState (:content String) (:voice? Bool)
          :schema $ quote StructDef
        'decode-message $ %{} 'CodeEntry
          :doc "|Checked legacy Map-to-Message decoder. Wrong field types are rejected rather than assumed from a schema."
          :code $ quote $ defn decode-message (data)
            decode-map-as
              .merge
                {} (:author |) (:text |) (:code? false)
                decode-map-as data $ Map Tag Dynamic
              , Message
          :schema $ quote $ Fn Input (-> Message) (:generics Input)
        'decode-story $ %{} 'CodeEntry
          :doc "|Checked history decoder; normalize missing message code flags before recursively decoding Story and Message."
          :code $ quote $ defn decode-story (data)
            let
                fields $ decode-map-as data $ Map Tag Dynamic
                messages $ decode-map-as
                  .unwrap $ get fields :messages
                  List $ Map Tag Dynamic
              decode-map-as
                assoc fields :messages $ map messages decode-message
                , Story
          :schema $ quote $ Fn Input (-> Story) (:generics Input)
        'decode-story-edn $ %{} 'CodeEntry
          :code $ quote $ defn decode-story-edn (value)
            let
                str-field $ fn (m key)
                  fn-type $ Fn (Map EdnValue EdnValue) String $ -> String
                  match
                    get m $ EdnValue :tag key
                    (:some v)
                      match v
                        (:string s) s
                        _ |
                    (:none) |
                bool-field $ fn (m key)
                  fn-type $ Fn (Map EdnValue EdnValue) String $ -> Bool
                  match
                    get m $ EdnValue :tag key
                    (:some v)
                      match v
                        (:bool b) b
                        _ false
                    (:none) false
                opt-num-field $ fn (m key)
                  fn-type $ Fn (Map EdnValue EdnValue) String $ -> (Option Number)
                  match
                    get m $ EdnValue :tag key
                    (:some v)
                      match v
                        (:number n) (Some n)
                        _ None
                    (:none) None
              match value
                (:map m)
                  let
                      raw-messages $ match
                        get m $ EdnValue :tag |messages
                        (:some v)
                          match v
                            (:list xs) xs
                            _ $ raise "|Expected :messages list in story EDN"
                        (:none) ([])
                      messages $ map raw-messages $ fn (item)
                        match item
                          (:map msg)
                            Message :author (str-field msg |author) :text (str-field msg |text) :code? (bool-field msg |code?) :floor $ opt-num-field msg |floor
                          _ $ raise "|Expected map for story message"
                    Story :idx (str-field m |idx) :title (str-field m |title) :messages messages
                _ $ raise "|Expected map for story EDN"
          :schema $ quote $ Fn EdnValue (-> Story)
        'decode-story-json $ %{} 'CodeEntry
          :code $ quote $ defn decode-story-json (value)
            let
                str-field $ fn (m key)
                  fn-type $ Fn (Map String JsonValue) String $ -> String
                  match (get m key)
                    (:some v)
                      match v
                        (:string s) s
                        _ |
                    (:none) |
                bool-field $ fn (m key)
                  fn-type $ Fn (Map String JsonValue) String $ -> Bool
                  match (get m key)
                    (:some v)
                      match v
                        (:bool b) b
                        _ false
                    (:none) false
                opt-num-field $ fn (m key)
                  fn-type $ Fn (Map String JsonValue) String $ -> (Option Number)
                  match (get m key)
                    (:some v)
                      match v
                        (:number n) (Some n)
                        _ None
                    (:none) None
              match value
                (:object m)
                  let
                      raw-messages $ match (get m |messages)
                        (:some v)
                          match v
                            (:array xs) xs
                            _ $ raise "|Expected messages array in story JSON"
                        (:none) ([])
                      messages $ map raw-messages $ fn (item)
                        match item
                          (:object msg)
                            Message :author (str-field msg |author) :text (str-field msg |text) :code? (bool-field msg |code?) :floor $ opt-num-field msg |floor
                          _ $ raise "|Expected object for story message"
                    Story :idx (str-field m |idx) :title (str-field m |title) :messages messages
                _ $ raise "|Expected object for story JSON"
          :schema $ quote $ Fn JsonValue (-> Story)
        'store $ %{} 'CodeEntry
          :code $ quote $ def store
            Store :states
              {} $ :cursor $ []
              , :messages $ []
          :schema $ quote Store
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.schema
    'app.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry
          :code $ quote $ defn updater (store op op-id op-time)
            match op
              (:states cursor s)
                assoc store :states $ decode-map-as
                  update-state-tree (:states store) cursor s
                  Map respo.schema/CoordKey app.schema/StateValue
              (:hydrate-storage data) data
              (:message data)
                assoc store :messages $ append (:messages store) data
              (:clear)
                assoc store :messages $ []
              (:swap-messages data) (assoc store :messages data)
          :schema $ quote $ Fn schema/Store schema/Op String Number (-> schema/Store)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.updater $ :require
          respo.cursor :refer $ update-state-tree
          app.schema :as schema
