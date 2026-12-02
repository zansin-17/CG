#ifdef __APPLE__
#include <GLUT/glut.h>
#else
#include <GL/glut.h>
#endif

#include <stdlib.h>
#include <math.h>
#include <stdio.h>
#include <time.h>

#define N 10000

typedef struct {
  float x;
  float y;
} Point;

Point triangle[3] = {
  {0.5f,0.1f},
  {0.1f,0.9f},
  {0.9f,0.9f}
};

// when pentagon Coordinates are from the site
//Point triangle[5] = {
//  {0.8f,0.4f},
//  {0.5f,0.8f},
//  {0.1f,0.6f},
//  {0.1f,0.2f},
//  {0.5f,0.1f}
//};

//when square vertices {0.1f, 0.1f},  
//  {0.8f, 0.1f}, 
//  {0.8f, 0.9f},
//  {0.1f, 0.9f}

Point points[N];

void createRandomPoints() {
    points[0] = (Point){0.5f, 0.5f};

    for (int i = 1; i < N; ++i) {
      //　when square rand() % 4 so change num of vertices
        int r = rand() % 3;
        points[i].x = (points[i - 1].x + triangle[r].x) / 2.0f;
        points[i].y = (points[i - 1].y + triangle[r].y) / 2.0f;
    }
}

void drawTriangleVertices() {
    glColor3f(1.0f, 1.0f, 0.0f);

    glBegin(GL_POINTS);
  //change num of vertices
    for (int i = 0; i < 3; ++i) {
        glVertex2f(triangle[i].x, triangle[i].y);
    }
    glEnd();
}

void drawRandomPoints() {
    glColor3f(0.0f, 0.0f, 1.0f);

    glBegin(GL_POINTS);
    for (int i = 0; i < N; ++i) {
        glVertex2f(points[i].x, points[i].y);
    }
    glEnd();
}

static void display(void) {
    glMatrixMode(GL_MODELVIEW);
    glLoadIdentity();

    // Repaint the background with the color 
    // specified by glClearColor()
    glClear(GL_COLOR_BUFFER_BIT);

    glPointSize(5.f);

    // TODO
    drawTriangleVertices();
    drawRandomPoints();

    
    glutSwapBuffers();
}


static void initGL(void) {
    // Set the color for painting the background (White)
    glClearColor(1.0, 1.0, 1.0, 1.0);

    // Set an orthographic projection
    glMatrixMode(GL_PROJECTION);
    glLoadIdentity();
    glOrtho(0.0, 1.0, 0.0, 1.0, -1.0, 1.0);
}


static void keyHandle(unsigned char key, int x, int y) {
    // Exit when ESC is pressed
    if (key == 27) exit(0);
}


int main(int argc, char** argv) {
    glutInit(&argc, argv);
    glutInitDisplayMode(GLUT_DOUBLE | GLUT_RGB);
    glutInitWindowSize(800, 800);
    glutInitWindowPosition(100, 100);
    glutCreateWindow("Setup");

    srand(time(NULL));//complete random
    createRandomPoints();
    initGL();
    
    glutDisplayFunc(display);
    glutKeyboardFunc(keyHandle);
    glutMainLoop();
    return 0;
}
