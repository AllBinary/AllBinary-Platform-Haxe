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
package org.allbinary.graphics.j2me.workarea;

import jre.awt.Component;
import jre.awt.Dimension;
//import java.awt.GridBagLayout;
import jre.util.EventListener;
import jre.util.HashMap;
import jre.util.LinkedList;
//import javax.swing.*;
//import javax.swing.tree.MutableTreeNode;
import org.allbinary.dom.DomHelper;
import org.allbinary.graphics.j2me.StatusFactory;
import org.allbinary.graphics.j2me.workarea.canvas.CanvasDom;
import org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel;
import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent;
import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventListener;
import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService;
import org.allbinary.graphics.j2me.workarea.properties.PropertiesJPanel;
import org.allbinary.graphics.j2me.workarea.tools.ToolJPanel;
import org.allbinary.log.LOGGING;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.util.BasicArrayList;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
//import java.awt.GridBagConstraints;
//import java.awt.GridLayout;
//import java.awt.event.KeyAdapter;
import jre.awt.event.KeyEvent;
//import javax.swing.JPanel;

@:allow(org.allbinary.graphics.j2me.workarea) class WorkAreaJPanel_Anon_initComponents_1 extends KeyAdapter {
    public var jouter : WorkAreaJPanel;
    public function new(jouter : WorkAreaJPanel) {
        super();
        this.jouter = jouter;
    }

    public function keyTyped(evt : KeyEvent) : Void {
        jouter.innerJPanelKeyTyped(evt);
    }

    public function keyPressed(evt : KeyEvent) : Void {
        jouter.innerJPanelKeyPressed(evt);
    }

    public function keyReleased(evt : KeyEvent) : Void {
        jouter.innerJPanelKeyReleased(evt);
    }

}

