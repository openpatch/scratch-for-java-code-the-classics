package boing;

import org.openpatch.scratch.*;

public class Impact extends Sprite {

  public Impact(Vector2 position) {
    this.setPosition(position);
    this.addAnimation("impact", "boing/assets/images/impact%d.png", 0, 4);
  }

  public void run() {
    this.playAnimation("impact", true);
    if (this.isAnimationPlayed()) {
      this.remove();
    }
  }

}
