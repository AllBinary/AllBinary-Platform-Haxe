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
package org.allbinary.animation;

import org.allbinary.graphics.GraphicsStrings;
import org.allbinary.logic.math.PrimitiveIntUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.math.PositionStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.json.me.JSONArray;
import org.json.me.JSONException;
import org.json.me.JSONObject;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class SVGAsJSONSimpleLoader {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new SVGAsJSONSimpleLoader();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : SVGAsJSONSimpleLoader;
    private static function get_instance() : SVGAsJSONSimpleLoader { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : SVGAsJSONSimpleLoader
    #else
    private static final instance : SVGAsJSONSimpleLoader = new SVGAsJSONSimpleLoader()
    #end
    ;
    public static function getInstance() : SVGAsJSONSimpleLoader {
        return SVGAsJSONSimpleLoader.instance;
    }

    private final graphicsStrings : GraphicsStrings = GraphicsStrings.getInstance();
    private final shapeTypeFactory : ShapeTypeFactory = ShapeTypeFactory.getInstance();
    private final KEY_SVG : String = "svg";
    private final KEY_X1 : String = "x1";
    private final KEY_Y1 : String = "y1";
    private final KEY_X2 : String = "x2";
    private final KEY_Y2 : String = "y2";
    private final KEY_CX : String = "cx";
    private final KEY_CY : String = "cy";
    private final KEY_R : String = "r";
    private final KEY_X : String = PositionStrings.getInstance().X;
    private final KEY_Y : String = PositionStrings.getInstance().Y;
    private final ERROR_PARSE_SVG_JSON : String = "Unable to parse SVG JSON";
    private final ERROR_MISSING_KEY_PREFIX : String = "Missing key: ";
    private final ERROR_INVALID_NUMBER_PREFIX : String = "Invalid number for key: ";
    private final ERROR_EXPECTED_OBJECT_PREFIX : String = "Expected object for: ";
    private final EMPTY_POINTS : haxe.ds.Vector<haxe.ds.Vector<Int>> = PrimitiveIntUtil.getTwoDimensionalArrayInstance();
    private final SHAPE_SEPARATOR : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy(([1000, 1000] : Array<Int>));
    private final CIRCLE_SEGMENTS : Int = 16;
    // throws Exception
    public function load(svgAsJson : String) : haxe.ds.Vector<haxe.ds.Vector<Int>> {
        if (svgAsJson == null) {
            return EMPTY_POINTS;
        }
        try {
            final root : JSONObject = new JSONObject(svgAsJson);
            final svgValue : Any = root.opt(KEY_SVG);
            final svg : JSONObject = (svgValue == null ? root : this.asObject(svgValue, KEY_SVG));
            final pointVector : BasicArrayList = new BasicArrayListD();
            final objectArray : haxe.ds.Vector<Any> = svg.keysAsArray();
            final size : Int = objectArray.length;
            for (index in 0...size) {
                final key : String = (cast objectArray[index] : String);
                final value : Any = svg.opt(key);
                if (jre.lang.JavaObject.equals(this.shapeTypeFactory.KEY_LINE, key)) {
                    this.addShapes(pointVector, value, this.shapeTypeFactory.LINE);
                } else if (jre.lang.JavaObject.equals(this.shapeTypeFactory, key)) {
                    this.addShapes(pointVector, value, this.shapeTypeFactory.CIRCLE);
                } else if (jre.lang.JavaObject.equals(this.shapeTypeFactory.KEY_RECT, key) || jre.lang.JavaObject.equals(this.shapeTypeFactory.KEY_RECTANGLE, key)) {
                    this.addShapes(pointVector, value, this.shapeTypeFactory.RECTANGLE);
                }
            }
            return this.toPoints(pointVector);
        } catch (e : JSONException) {
            throw new IllegalArgumentException(ERROR_PARSE_SVG_JSON, e);
        }
    }

    // throws Exception
    private function addShapes(pointVector : BasicArrayList, value : Any, shapeType : ShapeType) : Void {
        if (Std.isOfType(value, JSONArray)) {
            final array : JSONArray = (cast value : JSONArray);
            final size : Int = array.length();
            for (index in 0...size) {
                this.addShape(pointVector, array.opt(index), shapeType);
            }
        } else {
            this.addShape(pointVector, value, shapeType);
        }
    }

    // throws Exception
    private function addShape(pointVector : BasicArrayList, value : Any, shapeType : ShapeType) : Void {
        final shape : JSONObject = this.asObject(value, shapeType.getName());
        if (shapeType == this.shapeTypeFactory.LINE) {
            this.addLine(pointVector, shape);
        } else if (shapeType == this.shapeTypeFactory.CIRCLE) {
            this.addCircle(pointVector, shape);
        } else {
            this.addRectangle(pointVector, shape);
        }
    }

    // throws Exception
    private function addLine(pointVector : BasicArrayList, line : JSONObject) : Void {
        this.addPoint(pointVector, this.readInt_JSONObject_String(line, KEY_X1), this.readInt_JSONObject_String(line, KEY_Y1));
        this.addPoint(pointVector, this.readInt_JSONObject_String(line, KEY_X2), this.readInt_JSONObject_String(line, KEY_Y2));
        this.addSeparator(pointVector);
    }

    // throws Exception
    private function addCircle(pointVector : BasicArrayList, circle : JSONObject) : Void {
        final cx : Int = this.readInt_JSONObject_String(circle, KEY_CX);
        final cy : Int = this.readInt_JSONObject_String(circle, KEY_CY);
        final radius : Int = this.readInt_JSONObject_String(circle, KEY_R);
        for (index in 0...CIRCLE_SEGMENTS + 1) {
            final angle : Float = (jre.lang.JavaNumber.toFloat(Math.PI) *2.0 * index) / CIRCLE_SEGMENTS;
            final x : Int = (jre.lang.JavaMath.roundD(cx + (Math.cos(angle) * radius))).low;
            final y : Int = (jre.lang.JavaMath.roundD(cy + (Math.sin(angle) * radius))).low;
            this.addPoint(pointVector, x, y);
        }
        this.addSeparator(pointVector);
    }

    // throws Exception
    private function addRectangle(pointVector : BasicArrayList, rectangle : JSONObject) : Void {
        final x : Int = this.readInt_JSONObject_String_int(rectangle, KEY_X, 0);
        final y : Int = this.readInt_JSONObject_String_int(rectangle, KEY_Y, 0);
        final width : Int = this.readInt(rectangle, graphicsStrings.WIDTH);
        final height : Int = this.readInt(rectangle, graphicsStrings.HEIGHT);
        this.addPoint(pointVector, x, y);
        this.addPoint(pointVector, x + width, y);
        this.addPoint(pointVector, x + width, y + height);
        this.addPoint(pointVector, x, y + height);
        this.addPoint(pointVector, x, y);
        this.addSeparator(pointVector);
    }

    private function addPoint(pointVector : BasicArrayList, x : Int, y : Int) : Void {
        pointVector.add(haxe.ds.Vector.fromArrayCopy(([x, y] : Array<Int>)));
    }

    private function addSeparator(pointVector : BasicArrayList) : Void {
        pointVector.add(haxe.ds.Vector.fromArrayCopy(([SHAPE_SEPARATOR[0], SHAPE_SEPARATOR[1]] : Array<Int>)));
    }

    private function readInt(...args : Dynamic) : Dynamic {
        if (args.length == 2) {
            return this.readInt_JSONObject_String(args[0], args[1]);
        }
        if (args.length == 3) {
            return this.readInt_JSONObject_String_int(args[0], args[1], args[2]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: readInt");
    }

    // throws Exception
    private function readInt_JSONObject_String(anyType : JSONObject, key : String) : Int {
        final value : Any = anyType.get(key);
        if (value == null) {
            throw new IllegalArgumentException(ERROR_MISSING_KEY_PREFIX + key);
        }
        return this.toInt(value, key);
    }

    private function readInt_JSONObject_String_int(anyType : JSONObject, key : String, defaultValue : Int) : Int {
        try {
            if (anyType.has(key)) {
                final value : Any = anyType.get(key);
                return this.toInt(value, key);
            }
        } catch (e : haxe.Exception) {
            trace(e.details());
        }
        return defaultValue;
    }

    private function toInt(value : Any, key : String) : Int {
        if (jre.lang.JavaObject.isNumber(value)) {
            return jre.lang.JavaNumber.toInt(jre.lang.JavaMath.roundF(jre.lang.JavaObject.doubleValue(((cast value : Dynamic)))));
        }
        if (Std.isOfType(value, String)) {
            return jre.lang.JavaNumber.toInt(jre.lang.JavaMath.roundF(Std.parseFloat((cast value : String))));
        }
        throw new IllegalArgumentException(ERROR_INVALID_NUMBER_PREFIX + key);
    }

    private function asObject(value : Any, name : String) : JSONObject {
        if (Std.isOfType(value, JSONObject)) {
            return (cast value : JSONObject);
        }
        throw new IllegalArgumentException(ERROR_EXPECTED_OBJECT_PREFIX + name);
    }

    private function toPoints(pointVector : BasicArrayList) : haxe.ds.Vector<haxe.ds.Vector<Int>> {
        if (pointVector.size() == 0) {
            return EMPTY_POINTS;
        }
        final points : haxe.ds.Vector<haxe.ds.Vector<Int>> = haxe.ds.Vector.fromArrayCopy([for (index in 0...pointVector.size()) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...2) 0])]);
        for (index in 0...pointVector.size()) {
            final point : haxe.ds.Vector<Int> = (cast pointVector.get(index) : haxe.ds.Vector<Int>);
            points[index] = point;
        }
        return points;
    }

    // throws Exception
    public static function main(args : haxe.ds.Vector<String>) : Void {
        final svgAsJson : String = "{\"svg\": {\n" + "    \"rect\": {\n" + "        \"width\": 20,\n" + "        \"fill\": \"#008c00\",\n" + "        \"height\": 20\n" + "    },\n" + "    \"xmlns\": \"http://www.w3.org/2000/svg\",\n" + "    \"width\": 20,\n" + "    \"height\": 20\n" + "}}\n";
        final points : haxe.ds.Vector<haxe.ds.Vector<Int>> = SVGAsJSONSimpleLoader.getInstance().load(svgAsJson);
        final stringBuilder : StringMaker = new StringMaker();
        final size : Int = points.length;
        for (index in 0...size) {
            final size2 : Int = points[index].length;
            for (index2 in 0...size2) {
                stringBuilder.appendint(jre.lang.JavaNumber.toInt(points[index][index2]));
                stringBuilder.append(CommonSeps.getInstance().COMMA);
            }
        }
        trace(Std.string(stringBuilder));
    }

    public function new() {
    }
}

