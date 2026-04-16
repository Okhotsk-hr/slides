PFont font;
int page = 0;
int section = 0;
boolean nextpage = true;

void setup() {
    fullScreen();
}

void draw() {
    background(255);
    textSize(32);
    // 利用可能な日本語フォント名に変更してください（例："Meiryo"、"Yu Gothic" など）
    font = createFont("Meiryo", 32); // "Meiryo"がなければPFont.list()で表示された日本語フォント名に変更
    textFont(font);
    textAlign(CENTER, CENTER);
    // text("マリカン春LT2026", width / 2, height / 2); 
    
    fill(0);
    switch(page) {
        case 1:
            //トップページ
            top();
            break;
        case 2:
            //ハードウェアサークル
            hw();
            break;
        case 3:
            //未来工房
            miraif ();
            break;
        case 4:
            //ポケモン
            poke();
            break;
        case 5:
            //Ichigo鉄道
            ichigo();
            break;
        case 6:
            //FUNCoder
            funcoder();
            break;
    }  
}

void keyPressed() {
    if (keyCode ==  RIGHT) {
        if (nextpage) {
            page++;
            section = 0;
            nextpage = false;
        } else{
            section++;
        }
    }
    if (keyCode ==  LEFT) {
        if (nextpage) {
            page--;
            nextpage = false;
        } else{
            section--;
        }
    }
    println("Page: " + page);
}