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
package org.allbinary.graphics.j2me;

//import java.awt.*;
import jre.io.File;
import jre.util.HashMap;
//import javax.swing.*;
import org.allbinary.data.tree.dom.XslHelper;
import org.allbinary.dom.DomHelper;
import org.allbinary.graphics.j2me.dialog.NewWorkAreaJDialog;
import org.allbinary.graphics.j2me.dialog.RotateJDialog;
import org.allbinary.graphics.j2me.workarea.WorkAreaDom;
import org.allbinary.graphics.j2me.workarea.WorkAreaJPanel;
import org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface;
import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent;
import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService;
import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventSource;
import org.allbinary.gui.dialog.FileJDialog;
import org.allbinary.gui.dialog.FileJDialogListenerInterface;
import org.allbinary.gui.dialog.HashMapJDialogListenerInterface;
import org.allbinary.log.LOGGING;
import org.allbinary.logic.communication.log.GuiLog;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.math.AngleFactory;
import org.allbinary.string.CommonLabels;
import org.allbinary.string.CommonStrings;
import org.w3c.dom.Document;
//import java.awt.BorderLayout;
import jre.awt.Dimension;
//import java.awt.GridLayout;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
import jre.awt.event.KeyEvent;
//import java.awt.event.KeyListener;
//import java.awt.event.MouseAdapter;
//import java.awt.event.MouseEvent;
//import java.awt.event.WindowAdapter;
import jre.awt.event.WindowEvent;
//import javax.swing.JButton;
//import javax.swing.JFrame;
//import javax.swing.JLabel;
//import javax.swing.JMenu;
//import javax.swing.JMenuBar;
//import javax.swing.JMenuItem;
//import javax.swing.JPanel;
//import javax.swing.JTabbedPane;
//import javax.swing.JToolBar;
//import javax.swing.event.ChangeEvent;
//import javax.swing.event.ChangeListener;

@:allow(org.allbinary.graphics.j2me) class MyFrame_Anon_initComponents_22 extends MouseAdapter {
    public var jouter : MyFrame;
    public function new(jouter : MyFrame) {
        super();
        this.jouter = jouter;
    }

    public function mousePressed(evt : MouseEvent) : Void {
        jouter.autoRotateGenerationJMenuItemMousePressed(evt);
    }

}

