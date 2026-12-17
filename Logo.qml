import QtQuick
import QtQuick.Shapes

// Codeep's logo in one colour: the prompt mark of Codeep.svg (Codeep 4), a
// chevron of five tiles and a cursor of two, on its 961 x 961 grid. Drawn as a
// Shape so the colour is whatever the bar's foreground is at the moment — an
// Image of an SVG cannot be recoloured. The same path data is in
// assets/logo-mono.svg (test/package.test.mjs keeps the two together).
//
// `lit` is the "working" cue: -1 paints every tile the same; otherwise the
// chevron stays whole and one cursor tile is at full strength while the other
// is dimmed (an even `lit` lights the first, an odd one the second), so a
// timer stepping it makes the cursor blink from tile to tile. The caller steps
// it a few times a second, not every frame.
Item {
  id: root

  property color color: "white"
  property int lit: -1
  property real dimmed: 0.35

  implicitWidth: 16
  implicitHeight: 16

  function tone(index) {
    var a = root.lit < 0 || root.lit % 2 === index ? 1 : root.dimmed
    return Qt.rgba(root.color.r, root.color.g, root.color.b, root.color.a * a)
  }

  Shape {
    width: 961
    height: 961
    scale: root.width / 961
    transformOrigin: Item.TopLeft
    preferredRendererType: Shape.CurveRenderer

    // The chevron: five tiles stepping in to the tip and back out.
    ShapePath {
      fillColor: root.color
      strokeColor: "transparent"
      strokeWidth: 0
      PathSvg { path: "M 114 175 L 236.166672 175 L 236.166672 297.166687 L 114 297.166687 Z M 236.166672 297.166687 L 358.333344 297.166687 L 358.333344 419.333313 L 236.166672 419.333313 Z M 358.333344 419.333313 L 480.5 419.333313 L 480.5 541.5 L 358.333344 541.5 Z M 236.166672 541.5 L 358.333344 541.5 L 358.333344 663.666626 L 236.166672 663.666626 Z M 114 663.666626 L 236.166672 663.666626 L 236.166672 785.833313 L 114 785.833313 Z" }
    }
    // The cursor, one tile at a time.
    ShapePath {
      fillColor: root.tone(0)
      strokeColor: "transparent"
      strokeWidth: 0
      PathSvg { path: "M 602.666687 663.666626 L 724.833313 663.666626 L 724.833313 785.833313 L 602.666687 785.833313 Z" }
    }
    ShapePath {
      fillColor: root.tone(1)
      strokeColor: "transparent"
      strokeWidth: 0
      PathSvg { path: "M 724.833313 663.666626 L 847 663.666626 L 847 785.833313 L 724.833313 785.833313 Z" }
    }
  }
}
