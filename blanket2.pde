int N = 8; // number of squares
float S = 750.0/N;
float F = 6.0/7.0; // proportion
color[] colors = new color[4]; // colors to use in pattern
Tile[][] tiles = new Tile[N][N];

int[][] G = {
  {0,1,2,3}, //R0
  {1,2,3,0}, //R90
  {2,3,0,1}, //R180
  {3,0,1,2}, //R270
  {3,2,1,0}, //S
  {2,1,0,3}, //RS
  {1,0,3,2}, //RRS
  {0,3,2,1}, //RRRS
};

void setup()
{
  size(750,750);
  colorMode(HSB,100);
  ellipseMode(CENTER);
  rectMode(CENTER);
  textAlign(CENTER);
  
  colors[0] = color(0,0,0);
  colors[1] = color(76,100,55);
  colors[2] = color(6,100,100);
  colors[3] = color(15,50,100);
  
  for (int i=0; i<N; i++)
  {
    for (int j=0; j<N; j++)
    {
      tiles[i][j] = new Tile(i,j,compose(G[j],G[i]));
    }
  }
  
  background(0);
  noStroke();
  for (int i=0; i<N; i++)
  {
    for (int j=0; j<N; j++)
    {
      tiles[i][j].drawTile();
    }
  }
}

class Tile
{
  int row;
  int col;
  int[] perm;
  
  Tile(int r, int c, int[] p)
  {
    row = r;
    col = c;
    perm = p;
  }
  
  void drawTile()
  {
    noStroke();
    fill(colors[perm[3]]);
    square(S*(row+0.5),S*(col+0.5),S*F);
    
    if (arrayEquals(perm, new int[] {0,1,2,3})) //R0
    {
      fill(colors[perm[2]]);
      square(S*(row+0.5),S*(col+0.5),S*F*5/6);
      fill(colors[perm[1]]);
      square(S*(row+0.5),S*(col+0.5),S*F*4/6);
      fill(colors[perm[0]]);
      square(S*(row+0.5),S*(col+0.5),S*F*2/6);
    }
    else if (arrayEquals(perm, new int[] {1,2,3,0})) //R90
    {
      fill(colors[perm[2]]);
      ellipse(S*(row+0.5),S*(col+0.5),S*F*3.5/5,S*F*3.5/5);
      fill(colors[perm[1]]);
      ellipse(S*(row+0.5),S*(col+0.5),S*F*2.5/5,S*F*2.5/5);
      fill(colors[perm[0]]);
      ellipse(S*(row+0.5),S*(col+0.5),S*F*1.5/5,S*F*1.5/5);
    }
    else if (arrayEquals(perm, new int[] {2,3,0,1})) //R180
    {
      //afghan 1,3
      fill(colors[perm[2]]);
      square(S*(row+0.5),S*(col+0.5),S*F*4/5);
      fill(colors[perm[1]]);
      circle(S*(row+0.5),S*(col+0.5),S*F*2/5);
      fill(colors[perm[0]]);
      circle(S*(row+0.5),S*(col+0.5),S*F*1/5);
      
    }
    else if (arrayEquals(perm, new int[] {3,0,1,2})) //R270
    {
      fill(colors[perm[2]]);
      square(S*(row+0.5),S*(col+0.5),S*F*5/6);
      fill(colors[perm[1]]);
      circle(S*(row+0.5),S*(col+0.5),S*F*3.5/6);
      fill(colors[perm[0]]);
      circle(S*(row+0.5),S*(col+0.5),S*F*2/6);
    }
    else if (arrayEquals(perm, new int[] {3,2,1,0})) //S
    {
      fill(colors[perm[2]]);
      square(S*(row+0.5),S*(col+0.5),S*F*4/6);
      fill(colors[perm[1]]);
      square(S*(row+0.5),S*(col+0.5),S*F*2/6);
      fill(colors[perm[0]]);
      ellipse(S*(row+0.5),S*(col+0.5),S*F*1/6,S*F*1/6);
    }
    else if (arrayEquals(perm, new int[] {2,1,0,3})) //RS
    {
      // diamond
      fill(colors[perm[2]]);
      square(S*(row+0.5),S*(col+0.5),S*F*5/6);
      fill(colors[perm[1]]);
      diamond(S*(row+0.5),S*(col+0.5),S*F*3.5/6);
      fill(colors[perm[0]]);
      diamond(S*(row+0.5),S*(col+0.5),S*F*1.5/6);
    }
    else if (arrayEquals(perm, new int[] {1,0,3,2})) //RRS
    {
      // default
      fill(colors[perm[2]]);
      square(S*(row+0.5),S*(col+0.5),S*F*5/6);
      fill(colors[perm[1]]);
      square(S*(row+0.5),S*(col+0.5),S*F*4/6);
      fill(colors[perm[0]]);
      square(S*(row+0.5),S*(col+0.5),S*F*2/6);
    }
    else if (arrayEquals(perm, new int[] {0,3,2,1})) //RRRS
    {
      fill(colors[perm[2]]);
      ellipse(S*(row+0.5),S*(col+0.5),S*F*4/5,S*F*4/5);
      fill(colors[perm[1]]);
      flower(S*(row+0.5),S*(col+0.5),S*F*3/5,8);
      fill(colors[perm[0]]);
      ellipse(S*(row+0.5),S*(col+0.5),S*F*1/5,S*F*1/5);
    }
    else
    {
      fill(0,0,10);
      textSize(20);
      text("TEMP", S*(row+0.5), S*(col+0.5)+20); 
    }
  }
}


boolean arrayEquals(int[] a, int[] b)
{
  boolean eq = true;
  for (int i=0; i<a.length; i++)
  {
    if (a[i]!=b[i]) eq = false;
  }
  return eq;
}

// Returns g(f) composition
int[] compose(int[] f, int[] g)
{
  int[] h = new int[4];
  for (int i=0; i<4; i++) h[i] = g[f[i]];
  return h;
}


void square(float x, float y, float s)
{
  rect(x,y,s,s);
}

void circle(float x, float y, float d)
{
  ellipse(x,y,d,d);
}

void flower(float x, float y, float d, int N)
{
  ellipseMode(CENTER);
  pushMatrix();
  translate(x,y);
  for (int i=0; i<N; i++)
  {
    ellipse(0, 0, d*1.1, d*4/N);
    rotate(TWO_PI/N);
  }
  popMatrix();
}

void diamond(float x, float y, float d)
{
  quad(x+d/2,y,x,y+d/2,x-d/2,y,x,y-d/2);
}
