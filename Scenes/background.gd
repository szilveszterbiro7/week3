extends Control


func rect(x,y,w,h,color):
	draw_rect(Rect2(x,y,w,h),Color(color))
func _draw():
	draw_set_transform(Vector2.ZERO,0,size/Vector2(320,180))
	rect(0,0,320,180,"141927")
	rect(0,65,320,90,"1c2333")
	rect(0,105,320,50,"252c3b")
	draw_circle(Vector2(276,27),13,Color("c5c6b7"))
	draw_circle(Vector2(281,23),12,Color("141927"))
	for i in range(22):
		tree(i*16,145,35+(i*13)%38,"101521")
	rect(0,145,320,35,"10131b")
	for i in range(35):
		rect(215-i,145+i,20+i*2,1,"303039")
	rect(155,60,140,90,"352d32")
	rect(155,60,8,90,"241f27")
	rect(287,60,8,90,"241f27")
	for i in range(15):
		rect(149+i*3,60-i*2,152-i*6,2,"191720")
	rect(148,60,154,4,"0e1018")
	rect(174,28,10,22,"211e26")
	rect(155,89,140,3,"241f27")
	rect(155,117,140,3,"241f27")
	for row in range(3):
		for col in range(5):
			if row==2 and col==2:
				continue
			var x=167+col*26
			var y=69+row*28
			var lit=row==0 and col==3
			window(x,y,lit)
	rect(213,122,24,28,"19151b")
	rect(216,125,18,25,"392722")
	rect(224,125,2,25,"211918")
	rect(228,138,2,2,"c49752")
	rect(209,120,32,3,"15131b")
	tree(12,165,110,"090c13")
	tree(135,160,85,"090c13")
	tree(310,165,115,"090c13")
func window(x,y,lit):
	rect(x-2,y-2,16,20,"211e25")
	if lit:
		rect(x,y,12,16,"ffc477")
	else:
		rect(x,y,12,16,"0b1019")
	rect(x+5,y,2,16,"211e25")
	rect(x,y+7,12,2,"211e25")
	rect(x-3,y+16,18,2,"494047")
func tree(x,y,h,color):
	rect(x-2,y-h,4,h,color)
	for i in range(5):
		var width=6+i*3
		var height=y-h+i*h/7.0
		for k in range(10):
			var w=int(width*k/10.0)
			rect(x-w,height+k*2,w*2,2,color)
