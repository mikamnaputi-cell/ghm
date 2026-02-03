<!DOCTYPE html>
<html>
<head>
  <title>Draw & Color</title>
  <style>
    body { text-align:center; font-family: Arial; }
    canvas { border:1px solid #000; background:#fff; cursor: crosshair; }
  </style>
</head>
<body>

  <h1>Draw your country</h1>

  Color:
  <input type="color" id="color" value="#ff0000">
  Brush size:
  <input type="range" id="size" min="1" max="30" value="6">

  <br><br>

  <canvas id="canvas" width="800" height="500"></canvas>

  <script>
    const canvas = document.getElementById("canvas");
    const ctx = canvas.getContext("2d");

    const color = document.getElementById("color");
    const size = document.getElementById("size");

    let drawing = false;

    canvas.addEventListener("mousedown", () => drawing = true);
    canvas.addEventListener("mouseup", () => drawing = false);
    canvas.addEventListener("mouseleave", () => drawing = false);

    canvas.addEventListener("mousemove", (e) => {
      if (!drawing) return;
      ctx.fillStyle = color.value;
      ctx.beginPath();
      ctx.arc(e.offsetX, e.offsetY, size.value, 0, Math.PI * 2);
      ctx.fill();
    });
  </script>

</body>
</html>
