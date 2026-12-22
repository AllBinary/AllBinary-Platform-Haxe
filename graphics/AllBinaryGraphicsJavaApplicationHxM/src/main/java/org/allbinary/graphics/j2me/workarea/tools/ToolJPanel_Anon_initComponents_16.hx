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
package org.allbinary.graphics.j2me.workarea.tools;

//import java.awt.Font;
//import java.awt.GridLayout;
//import java.awt.event.MouseAdapter;
//import java.awt.event.MouseEvent;
//import javax.swing.JButton;
//import javax.swing.JList;
//import javax.swing.JPanel;

@:allow(org.allbinary.graphics.j2me.workarea.tools) class ToolJPanel_Anon_initComponents_16 extends MouseAdapter {
    public var jouter : ToolJPanel;
    public function new(jouter : ToolJPanel) {
        super();
        this.jouter = jouter;
    }

    public function mousePressed(evt : MouseEvent) : Void {
        jouter.dottedFillRountRectJButtonMousePressed(evt);
    }

}

