attribute vec4 vPosition; 
attribute vec4 vNormal;

varying vec4 oNormal;
varying vec4 oPosition;

uniform mat4 MVMatrix;      // モデルビュー行列
uniform mat4 NormalMatrix;  // 法線行列 (MVMatrixの逆転置)
uniform mat4 PMatrix;       // 射影行列

void main()
{
  // 頂点座標をクリップ空間へ変換
  gl_Position = PMatrix * MVMatrix * vPosition;
  
  vec4 N = NormalMatrix * vNormal;
  N.w = 0.0;
  oNormal = normalize(N);
  
  // eye space 上の位置を渡す（フラグメント側で距離計算などに使える）
  oPosition = MVMatrix * vPosition;
}
