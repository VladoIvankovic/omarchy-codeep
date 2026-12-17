import QtQuick
import QtQuick.Shapes

// Deep Bot, Codeep 4's mascot, from the artwork on codeep.dev (a 12 x 9 grid
// of square pixels), in one colour. The antenna, the ears and the shell stay
// put; the visor is cut out of the shell (even-odd), so the panel shows
// through it, and only the eyes in it change with `mood`, as on the website:
//
//   sleeping   no Codeep running (the eyes at two-thirds strength)
//   ready      idle, or waiting for you
//   thinking   working (one step of the caller's timer)
//   coding     working (the other step; the static cue without the animation)
//
// The same path data is in assets/mascot.svg and assets/mascot-mono.svg
// (test/package.test.mjs keeps them together).
Item {
  id: root

  property color color: "white"
  property string mood: "ready"

  implicitWidth: 40
  implicitHeight: Math.round(implicitWidth * 9 / 12)

  readonly property var visors: ({
    "sleeping": "M3 5H5V5.5H3Z M7 5H9V5.5H7Z",
    "ready": "M3 4H5V6H3Z M7 4H9V6H7Z",
    "thinking": "M4 4H5V6H4Z M8 4H9V5H8Z",
    "coding": "M3 3.5H4V4.5H3Z M4 4.5H5V5.5H4Z M3 5.5H4V6.5H3Z M7 5.5H9V6.5H7Z"
  })

  Shape {
    width: 12
    height: 9
    scale: root.width / 12
    transformOrigin: Item.TopLeft
    preferredRendererType: Shape.CurveRenderer

    // The antenna and the two ears.
    ShapePath {
      fillColor: root.color
      strokeColor: "transparent"
      strokeWidth: 0
      PathSvg { path: "M5 0H7V1H5Z M0 4H1V6H0Z M11 4H12V6H11Z" }
    }
    // The stepped shell with its visor cut out.
    ShapePath {
      fillColor: root.color
      strokeColor: "transparent"
      strokeWidth: 0
      fillRule: ShapePath.OddEvenFill
      PathSvg { path: "M2 1H10V2H11V8H10V9H7V8H5V9H2V8H1V2H2Z M2 3H10V7H2Z" }
    }
    // The eyes.
    ShapePath {
      fillColor: root.mood === "sleeping" ? Qt.rgba(root.color.r, root.color.g, root.color.b, root.color.a * 0.62) : root.color
      strokeColor: "transparent"
      strokeWidth: 0
      PathSvg { path: root.visors[root.mood] || root.visors["ready"] }
    }
  }
}
