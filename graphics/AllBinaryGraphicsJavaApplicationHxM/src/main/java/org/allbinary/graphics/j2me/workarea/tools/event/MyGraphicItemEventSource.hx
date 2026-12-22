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
package org.allbinary.graphics.j2me.workarea.tools.event;

//import javax.swing.tree.MutableTreeNode;

class MyGraphicItemEventSource {
    private var command : String;
    private var treeNode : MutableTreeNode;
    private var angle : Float = 0.0;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(MyGraphicItemEventSource);
        if (args.length == 2) {
            final command : String = args[0];
            final treeNode : MutableTreeNode = args[1];
            this._newMyGraphicItemEventSource0(command, treeNode);
        }
        else if (args.length == 3) {
            final command : String = args[0];
            final angle : Float = args[1];
            final treeNode : MutableTreeNode = args[2];
            this._newMyGraphicItemEventSource1(command, angle, treeNode);
        }
    }

    private function _newMyGraphicItemEventSource0(command : String, treeNode : MutableTreeNode) : Void {
        this.command = command;
        this.treeNode = treeNode;
    }

    private function _newMyGraphicItemEventSource1(command : String, angle : Float, treeNode : MutableTreeNode) : Void {
        this.command = command;
        this.treeNode = treeNode;
        this.setAngle(angle);
    }

    public function getCommand() : String {
        return this.command;
    }

    public function getTreeNode() : MutableTreeNode {
        return this.treeNode;
    }

    public function getAngle() : Float {
        return this.angle;
    }

    public function setAngle(angle : Float) : Void {
        this.angle = angle;
    }

}

