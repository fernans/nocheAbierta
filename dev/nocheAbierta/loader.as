package nocheAbierta {
	import flash.display.MovieClip;
	import flash.events.*;
	import flash.ui.Keyboard;
	
	public class loader extends MovieClip {
		var m:mural;
		var ready:Boolean;
		var estado:Number;
		var titulo:String;
		
		function loader() {
			titulo="-No image-";
			texto.text=titulo;
			luz.gotoAndStop("rojo");
			estado=1; // display
			stop();
		}
		
		function onMyEnterFrame(evt:Event) {
			ready=m.ready;
			if (ready) {
				removeEventListener(Event.ENTER_FRAME,this.onMyEnterFrame);
				luz.gotoAndStop("verde");
			}
		}
		
		public function setMural(_m:mural) {
			m=_m;
			addEventListener(MouseEvent.CLICK,this.onmyKeyDown);
		}
		
		function onmyKeyDown(evt:MouseEvent) {
			if (estado!=1) {//restaurar estado
				estado=1;
				texto.text=titulo;
				if (ready) luz.gotoAndStop("verde");
				else luz.gotoAndStop("rojo");
				if (!ready) {
					removeEventListener(Event.ENTER_FRAME,this.onMyEnterFrame); //por si acaso
					addEventListener(Event.ENTER_FRAME,this.onMyEnterFrame);
				}
				return;
			}
			estado=2;
			gotoAndStop("input");
			texto.text=titulo;
			removeEventListener(MouseEvent.CLICK,this.onmyKeyDown);
			aceptar.addEventListener(MouseEvent.CLICK,this.onAceptarKeyDown);
			cancelar.addEventListener(MouseEvent.CLICK,this.onCancelarKeyDown);
			texto.addEventListener(KeyboardEvent.KEY_DOWN, this.onTextKeyDown);
			stage.focus=texto;
			texto.setSelection(0,texto.length);
		}
		
		function onAceptarKeyDown(evt:MouseEvent) {
			titulo=texto.text;
			addEventListener(MouseEvent.CLICK,this.onmyKeyDown);
			cancelar.removeEventListener(MouseEvent.CLICK,this.onCancelarKeyDown);
			aceptar.removeEventListener(MouseEvent.CLICK,this.onAceptarKeyDown);
			texto.removeEventListener(KeyboardEvent.KEY_DOWN, this.onTextKeyDown);
			this.gotoAndStop("display");
			ready=false;
			m.loadImage("images/"+titulo+".png");
		}
		
		function onCancelarKeyDown(evt:MouseEvent) {
			addEventListener(MouseEvent.CLICK,this.onmyKeyDown);
			cancelar.removeEventListener(MouseEvent.CLICK,this.onCancelarKeyDown);
			aceptar.removeEventListener(MouseEvent.CLICK,this.onAceptarKeyDown);
			texto.removeEventListener(KeyboardEvent.KEY_DOWN, this.onTextKeyDown);
			this.gotoAndStop("display");
		}
		
		function onTextKeyDown(evt:KeyboardEvent) {
			if (evt.keyCode == Keyboard.ENTER) {onAceptarKeyDown(null);onmyKeyDown(null);}
			if (evt.keyCode == Keyboard.ESCAPE) {onCancelarKeyDown(null);onmyKeyDown(null);}
		};
	}
}