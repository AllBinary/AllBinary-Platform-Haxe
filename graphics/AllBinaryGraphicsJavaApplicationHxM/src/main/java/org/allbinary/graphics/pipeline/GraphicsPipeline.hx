/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
package org.allbinary.graphics.pipeline;

import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

class GraphicsPipeline extends BasicGraphicsPipeline {
    public function new(points : BasicArrayList) {
        super(points);
    }

    // throws Exception
    public function rotateTheta(aTheta : Float) : Void {
        var newVector : BasicArrayList = new BasicArrayListD();
        var size : Int = this.pointBasicArrayList.size();
        for (index in 0...size) {
            var secondPoint : GPoint = (cast pointBasicArrayList.get(index) : GPoint);
            var secondX : Float = (jre.lang.JavaNumber.toFloat(secondPoint.getX()) *Math.cos(aTheta)) - (jre.lang.JavaNumber.toFloat(secondPoint.getY()) *Math.sin(aTheta));
            var secondY : Float = (jre.lang.JavaNumber.toFloat(secondPoint.getX()) *Math.sin(aTheta)) + (jre.lang.JavaNumber.toFloat(secondPoint.getY()) *Math.cos(aTheta));
            var point : GPoint = PointFactory.getInstance().createXY((jre.lang.JavaMath.d2i(secondX)), (jre.lang.JavaMath.d2i(secondY)));
            newVector.add(point);
        }
        this.pointBasicArrayList = newVector;
    }

}

