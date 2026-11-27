package nocheAbierta {
	import flash.display.MovieClip;
	import flash.events.*;
	import flash.media.*;
	import flash.display.BitmapData;
	import flash.display.Bitmap;
	import flash.display.Sprite;
	import flash.geom.*;
	import flash.printing.*;
	
	public class boton extends MovieClip {
		private var m:mural;
		private var cam:Video;
		private var temp:MovieClip;
		private var fase:Number=-1;
		
		public function boton() {
			boton_clip.addEventListener(MouseEvent.CLICK,onMouseDown);
			titulo.addEventListener(MouseEvent.CLICK,onMouseDown);
		}
		
		public function init(_m:mural, _cam:Video, _titulo:String) {
			m=_m;
			cam=_cam;
			titulo.text=_titulo;
		}
	
		public function onMouseDown(evt:Event):void {
			trace(this.name+": "+cam.name);
			if (!m.ready) return;
			if (fase!=-1) return;
			
			var bd:BitmapData = new BitmapData(640, 480, true, 0xFF000000);
			var mm:Matrix = new Matrix();
			trace("camera res: "+cam.scaleX+" x "+cam.scaleY);
			mm.scale(cam.scaleX,cam.scaleY);	// de 160x120  x4  hasta los 640x480
			bd.draw(cam,mm);
			

			var br,mr:Number;
			br=int(brillo.text);
			mr=int(margen.text);
			m.lanzarSilueta(bd, br+mr , br-mr );
			
			if (m.imprimir) {
				//situar silueta sobre la camara, antes de capturar
				temp = new MovieClip();
				temp.addChild(new blank());
				temp.addChild(new Bitmap(bd));
				stage.addChild(temp);
				temp.x=cam.x;
				temp.y=cam.y;
				fase=0;
				this.addEventListener(Event.ENTER_FRAME,finishPrint);
			}
			
			/*
			var pj:PrintJob = new PrintJob();
			//pj.jobName = "silueta "+cam.name;
			//if (pj.start2(null,false)) {	
			if (pj.start()) {
				//pj.orientation= PrintJobOrientation.LANDSCAPE;
				var b:Bitmap = new Bitmap(bd);
				var s:Sprite = new Sprite();
				s.addChild(b);
				s.rotation = 90;
				//pj.orientation = PrintJobOrientation.LANDSCAPE;
				pj.addPage(s);
				pj.send();
			} else {
				//pj.terminate();
				trace ("ERROR IMPRIMIENDO!");
			}
			//*/
		}
		
		public function finishPrint(evt:Event) {
			if (fase==1) {
				trace("starPrint");
				// imprimir por NorthCode
				ssCore.Printer.printWindow({x:cam.x, y:cam.y, width:cam.width, height:cam.height, center:true, clientOnly:true, fitToPage:true}); //
			} else if (fase==2) {
				trace("finishPrint");
				removeEventListener(Event.ENTER_FRAME,finishPrint);
				// y eliminar la silueta despues
				stage.removeChild(temp);
				//delete temp;
				trace("update contador");
				main(parent).contador.text=m.count.toString();
				fase=-1;
				return;
			}
			fase++;
		}
	}
}