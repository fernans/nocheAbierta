package nocheAbierta {
	import flash.display.MovieClip;
	import flash.events.*;
	import flash.display.*;
	import flash.geom.ColorTransform;
	
	public class silueta extends MovieClip {
		
		public var targetx,targety,targetscale:Number;
		public var alphamin,alphamax:Number;
		public var targetcolor:uint;
		private var wait:Number;
		private var flashazo:MovieClip = new MovieClip();
		
		function silueta() {
			wait=10;
			addEventListener(Event.ENTER_FRAME,onEnterToFrame);
		}
		
		function setImage(bd:BitmapData) {
			//pegar el bitmap de fondo
			var mc:MovieClip = new MovieClip();
			mc.addChild(new Bitmap(bd));
			mc.x-=mc.width/2; mc.y-=mc.height/2;
			// teñir de color al fondo
			var red:uint = targetcolor >> 16 & 0xFF;
			var green:uint = targetcolor >> 8 & 0xFF;
			var blue:uint = targetcolor & 0xFF;
			addChild(mc);
			
			
			// crear copia para flashazo
			var bd2:BitmapData = bd.clone();
			flashazo.addChild(new Bitmap(bd2));
			flashazo.x-=flashazo.width/2; flashazo.y-=flashazo.height/2;
			addChild(flashazo);
			
			// (procesar bitmap de fondo -alpha- tras la copia
			procesarBitmap(bd);
			mc.transform.colorTransform=new ColorTransform(1,1,1,1,red,green,blue,0);
			
		}
		
		private function procesarBitmap(bd:BitmapData) {
			var min,max,factor:Number;
			min=alphamin/100*255; max=alphamax/100*255;
			if (max==min) factor=1; else factor=255/(max-min);
			var p:uint; 
			var r,g,b,a:Number;
			for (var y:uint=0; y<bd.height; y++)
				for (var x:uint=0; x<bd.width; x++) {
					p=bd.getPixel32(x,y);
					r = p >> 16 & 0xFF;
					g = p >> 8 & 0xFF;
					b = p & 0xFF;
					p = (r+g+b+b)>>2;	// media aritmetica (azul cuenta doble)
					a = ((255-p)-min)*factor;
					if (a>255) a=255;
					if (a<0) a=0;
					p = (int(a)<<24) | (p<<16) | (p<<8) | (p);
					bd.setPixel32(x,y,p);
				}
		}
		
		function onEnterToFrame(evt:Event) {
			if (wait>=0) {
				wait--; 
				flashazo.alpha=(wait/8);
				if (wait==0) flashazo.visible=false;
				return;
			}
			
			
			var avx:Number=(targetx-this.x)/4;
			var avy:Number=(targety-this.y)/4;
			this.x+=avx;
			this.y+=avy;
			this.scaleX+=(targetscale-this.scaleX)/4;
			this.scaleY+=(targetscale-this.scaleY)/4;
			
			//parar
			if (Math.abs(avx)<1 && Math.abs(avy)<1 ) {
				this.scaleX=this.scaleY=targetscale;
				this.x=targetx;
				this.y=targety;
				removeEventListener(Event.ENTER_FRAME,onEnterToFrame);
			}
		}

	}
}
