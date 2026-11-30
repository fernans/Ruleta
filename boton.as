package  {
	
	import flash.display.SimpleButton;
	import flash.display.MovieClip;
	import flash.ui.Keyboard;
	import flash.events.Event;
	import flash.events.MouseEvent;
	import flash.events.KeyboardEvent;
	
	
	public class boton extends SimpleButton {
		
		
		public function boton() {
			// constructor code
			this.addEventListener(MouseEvent.CLICK, pulsar);
		}
		
		public function pulsar(e:Event) {
			var ke:KeyboardEvent = new KeyboardEvent(KeyboardEvent.KEY_DOWN,true,false,0,Keyboard.SPACE);
			(parent as Ruleta).keyDown(ke);
		}
	}
	
}
