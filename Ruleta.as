package  {
	
	import flash.display.MovieClip;
	import flash.display.Bitmap;
	import flash.events.Event;
	import flash.events.KeyboardEvent;
	import flash.events.MouseEvent;
	import flash.ui.Keyboard;
	import flash.ui.Mouse;
	import fl.transitions.Tween;
	import fl.transitions.easing.*;
	import flash.net.URLLoader;
	import flash.net.URLRequest;
	import flash.xml.XMLDocument;
	import flash.xml.XMLNode;
	import flash.display.Loader;
	import flash.geom.Rectangle;
	import flash.display.StageDisplayState;
	import flash.display.StageScaleMode;
	import flash.display.StageQuality;
	
	public class Ruleta extends MovieClip {
		
		public var zonas:Number = 6;
		public var offsetBase:Number=15;
		
		public var premios:Array;
		public var bloques:Array;
		public var currentBloque:Number=0;
		public var casillas:Array;
		public var lastPremio:Number;
		public var contador:Number=100000;
		
		public var lastRotation:Number;
		
		public var urlLoader:URLLoader;
		public var imageLoader:Loader;
		
		public function Ruleta() {
			// constructor code
			//flash.system.fscommand("allowscale", "true");
			//flash.system.fscommand("fullscreen","true");
			
			addEventListener(Event.ADDED_TO_STAGE, preInit);
		}
		
		public function preInit(e:Event) {
			stage.displayState = StageDisplayState.FULL_SCREEN_INTERACTIVE;
			stage.scaleMode = StageScaleMode.EXACT_FIT;
			Mouse.hide();
			this.hud.visible=false;
			urlLoader = new URLLoader();
			urlLoader.addEventListener(Event.COMPLETE,init);
			urlLoader.load(new URLRequest("config.xml"));
			imageLoader=new Loader();
			imageLoader.contentLoaderInfo.addEventListener(Event.COMPLETE, imageLoaded);
		}
		
		public function imageLoaded(e:Event) {
			trace ("::: imageLoaded :::");
			var t:MovieClip = this.ruleta.rueda.rueda_gr;
			while (t.numChildren>0) t.removeChildAt(0);
			var r:Rectangle=imageLoader.content.getRect(this);
			if (r.x==0)	imageLoader.content.x=-imageLoader.content.width/2;
			if (r.y==0) imageLoader.content.y=-imageLoader.content.height/2;
			(imageLoader.content as Bitmap).smoothing = true;
			t.addChild(imageLoader.content);
		}
		
		public function init(e:Event) {
			stage.removeEventListener(KeyboardEvent.KEY_DOWN, keyDown);
			stage.addEventListener(KeyboardEvent.KEY_DOWN, keyDown);
			this.ruleta.rotation=offsetBase;
			
			//bJugar.removeEventListener(MouseEvent.CLICK, pboton);
			//bJugar.addEventListener(MouseEvent.CLICK, pboton);
			
			var xml:XMLDocument = new XMLDocument(urlLoader.data);
			trace("XML-loaded");
			var t:XMLNode = xml.firstChild; //premios
			t=t.firstChild; //primer bloque
			while (t!=null) {
				if (t.localName=="tiradas") {
					contador=t.attributes.max; 
				} else if (t.localName=="ruleta") {
					if (t.attributes.zonas!=null)	zonas=t.attributes.zonas;
					if (t.attributes.url!=null) {
						imageLoader.load(new URLRequest(t.attributes.url));
					}
				} else if (t.localName=="casillas") {
					casillas=new Array();
					var casilla:XMLNode = t.firstChild;
					while (casilla!=null) {
						if (casilla.localName=="casilla") {
							var tempArray:Array = new Array();
							var lugar:XMLNode = casilla.firstChild;
							while (lugar!=null) {
								if (lugar.localName=="lugar") {
									trace("posicion: "+lugar.attributes.posicion);
									tempArray.push(Number(lugar.attributes.posicion));
								}
								lugar=lugar.nextSibling;
							}
							trace("added to casilla: "+casilla.attributes.premio);
							casillas[casilla.attributes.premio]=tempArray;
						}
						casilla=casilla.nextSibling;
					}
					
				} else if (t.localName=="bloques") {
					bloques=new Array();
					var bloque:XMLNode = t.firstChild;
					while (bloque!=null) {
						if (bloque.localName=="bloque") {
							var tempArray2:Array = new Array();
							var premio:XMLNode = bloque.firstChild;
							while (premio!=null) {
								if (premio.localName=="premio") {
									trace("premio: "+premio.attributes.num);
									tempArray2.push(Number(premio.attributes.num)+1);
								}
								premio=premio.nextSibling;
							}
							trace("added to bloque: "+bloque.attributes.num);
							bloques[bloque.attributes.num]=tempArray2;
						}
						bloque=bloque.nextSibling;
					}
				}
				t=t.nextSibling;
			}	
			// fin parsing XML

			currentBloque=0;
			premios=(bloques[currentBloque] as Array).slice();
			lastPremio=-1;
			removeEventListener(Event.ENTER_FRAME, enterFrame);
			addEventListener(Event.ENTER_FRAME, enterFrame);
		}
		
		public function enterFrame(e:Event) {
			this.hud.labelPremios.text = premios.toString();
			this.hud.labelUltimo.text=(lastPremio+1).toString();
			this.hud.labelContador.text=contador.toString();
			//flecha
			var temp:Number=(this.ruleta.rueda.rueda_gr.rotation+this.ruleta.rotation);
			var vel:Number = temp-lastRotation;
			lastRotation=temp;
			//if (vel<0) vel+=360;
			if (vel>10) { //siempre subida
				this.flecha.rotation=-25+(Math.random()*6-3);
			} else {	//dar saltos
				temp+=180/zonas;	//offset al centro
				temp+=offsetBase;
				if (temp<0) temp+=360;
				temp=(temp%(360/zonas));
				if (temp<(10) && vel>0) { // girar palo
					this.flecha.rotation=Math.min((-temp*2),this.flecha.rotation);
				} else { // regresar palo
					if (this.flecha.rotation<0) this.flecha.rotation+=3; else this.flecha.rotation=0;
				}
			}
		}
		
		/*
		public function pboton(e:Event) {
			trace ("Jugar: CLICK");
			var ke:KeyboardEvent = new KeyboardEvent(KeyboardEvent.KEY_DOWN);
			ke.keyCode = Keyboard.SPACE;
			keyDown(ke);
		}
		//*/
		
		public function keyDown(e:KeyboardEvent) {
			var myTween:Tween;
			var area:Number=(360/zonas)*0.5;
			var r:Number=(Math.random()*area)-(area*0.5)+offsetBase;
			if (e.keyCode==Keyboard.R) {
				init(null);
			}
			if (e.keyCode==Keyboard.ENTER) {
				this.hud.visible = !this.hud.visible;
			}
			if (e.keyCode==Keyboard.NUMBER_0) {
				this.ruleta.rotation=0;
				if (lastPremio!=-1) {
					contador++;
					premios.push(lastPremio+1);
					lastPremio=-1;
				}
			}
			if (this.ruleta.rueda.currentFrame==1) {
				if (e.keyCode==Keyboard.SPACE) {
					if (contador>0) {
						//fin de bloque... siguiente bloque
						if (premios.length==0) {
							//ultimo bloque... primer bloque
							currentBloque++;
							if (currentBloque>=bloques.length) currentBloque=0;
							premios=(bloques[currentBloque] as Array).slice();
						}
						//elegir premio
						var select:Number=Math.floor((Math.random()*premios.length));
						lastPremio = (premios[select]-1);
						//eliminar antiguo premio
						premios.splice(select,1);
						contador--;
						//elegir casilla (donde esté ese premio)
						var equi:Array = casillas[lastPremio];
						var cual:Number = Math.floor(Math.random()*(equi.length-1))
						var target:Number=equi[cual];
						var v:Number=target*(360/zonas);
						myTween = new Tween(this.ruleta, "rotation", Regular.easeOut , this.ruleta.rotation, 360-v+r, 2, true);
						this.ruleta.rueda.gotoAndPlay(2);
					}
				}

				if (e.keyCode==Keyboard.NUMBER_1) {
					//this.ruleta.rotation=0;
					
					myTween = new Tween(this.ruleta, "rotation", Regular.easeOut , this.ruleta.rotation, 360+0+r, 2, true);
					this.ruleta.rueda.play();				
				}
				if (e.keyCode==Keyboard.NUMBER_2) {
					//this.ruleta.rotation=0;
					myTween = new Tween(this.ruleta, "rotation", Regular.easeOut , this.ruleta.rotation, 360-(360/zonas)+r, 2, true);
					this.ruleta.rueda.play();
				}
				if (e.keyCode==Keyboard.NUMBER_3) {
					//this.ruleta.rotation=0;
					myTween = new Tween(this.ruleta, "rotation", Regular.easeOut , this.ruleta.rotation, 360-(360*2/zonas)+r, 2, true);
					this.ruleta.rueda.play();
				}
				if (e.keyCode==Keyboard.NUMBER_4) {
					//this.ruleta.rotation=0;
					myTween = new Tween(this.ruleta, "rotation", Regular.easeOut , this.ruleta.rotation, 360-(360*3/zonas)+r, 2, true);
					this.ruleta.rueda.play();
				}
				if (e.keyCode==Keyboard.NUMBER_5) {
					//this.ruleta.rotation=0;
					myTween = new Tween(this.ruleta, "rotation", Regular.easeOut , this.ruleta.rotation, 360-(360*4/zonas)+r, 2, true);
					this.ruleta.rueda.play();
				}
				if (e.keyCode==Keyboard.NUMBER_6) {
					//this.ruleta.rotation=0;
					myTween = new Tween(this.ruleta, "rotation", Regular.easeOut , this.ruleta.rotation, 360-(360*5/zonas)+r, 2, true);
					this.ruleta.rueda.play();
				}
			} //end if currentFrame==1
		}
		
	}
	
}
