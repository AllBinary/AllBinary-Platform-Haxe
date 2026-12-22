/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
package org.allbinary.util;

import jre.util.Vector;
//import jsinterop.annotations.JsType;

class ABVector<E> extends Vector<E> {
    public override function ensureCapacity(minCapacity : Int) : Void {
        super.ensureCapacity(minCapacity);
    }

    public override function capacity() : Int {
        return super.capacity();
    }

    public override function size() : Int {
        return super.size();
    }

    public override function isEmpty() : Bool {
        return super.isEmpty();
    }

    public override function contains(obj : Any) : Bool {
        return super.contains(obj);
    }

    public override function indexOf(obj : Any) : Int {
        return super.indexOf(obj);
    }

    public override function lastIndexOf(obj : Any) : Int {
        return super.lastIndexOf(obj);
    }

    public override function elementAt(index : Int) : E {
        return super.elementAt(index);
    }

    public override function firstElement() : E {
        return super.firstElement();
    }

    public override function lastElement() : E {
        return super.lastElement();
    }

    public override function setElementAt(obj : E, index : Int) : Void {
        super.setElementAt(obj, index);
    }

    public override function removeElementAt(index : Int) : Void {
        super.removeElementAt(index);
    }

    public override function addElement(obj : E) : Void {
        super.addElement(obj);
    }

    public override function insertElementAt(obj : E, index : Int) : Void {
        super.insertElementAt(obj, index);
    }

    public override function removeElement(obj : Any) : Bool {
        return super.removeElement(obj);
    }

    public override function removeAllElements() : Void {
        super.removeAllElements();
    }

    public override function clone() : Any {
        return super.clone();
    }

    public override function toArray() : haxe.ds.Vector<Any> {
        return super.toArray();
    }

    public override function set(index : Int, element : E) : E {
        return super.set(index, element);
    }

    public override function add(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.add_E(args[0]);
        }
        if (args.length == 2) {
            this.add_int_E(args[0], args[1]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: add");
    }

    public function add_E(element : E) : Bool {
        return super.add(element);
    }

    public override function remove(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.remove_Any(args[0]);
        }
        if (args.length == 1) {
            return this.remove_int(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: remove");
    }

    public function remove_Any(obj : Any) : Bool {
        return super.remove(obj);
    }

    public function add_int_E(index : Int, element : E) : Void {
        super.add(index, element);
    }

    public function remove_int(index : Int) : E {
        return super.remove(index);
    }

    public override function clear() : Void {
        super.clear();
    }

    public override function equals(obj : Any) : Bool {
        return super.equals(obj);
    }

    public override function hashCode() : Int {
        return super.hashCode();
    }

    public override function toString() : String {
        return super.toString();
    }

    public function removeRange(fromIndex : Int, toIndex : Int) : Void {
        super.removeRange(fromIndex, toIndex);
    }

    public function new() {
        super();
    }
}

