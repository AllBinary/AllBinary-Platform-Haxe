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
package org.allbinary.graphics.j2me.dialog;

import jre.awt.Dimension;
//import java.awt.GridLayout;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import javax.swing.JTextField;
//import javax.swing.JButton;
//import javax.swing.JLabel;
import org.allbinary.graphics.j2me.GraphicsException;
import org.allbinary.graphics.j2me.MyFrame;
import org.allbinary.graphics.j2me.workarea.WorkAreaJPanel;
import org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface;
import jre.awt.Frame;
//import java.awt.event.WindowAdapter;
import jre.awt.event.WindowEvent;
//import javax.swing.JDialog;

@:allow(org.allbinary.graphics.j2me.dialog) class NewWorkAreaJDialog_Anon_init_1 implements ActionListener {
    public var jouter : NewWorkAreaJDialog;
    public function new(jouter : NewWorkAreaJDialog) {
        this.jouter = jouter;
    }

    public function actionPerformed(evt : ActionEvent) : Void {
        try {
            jouter.disposeNewDialog();
        } catch (e : haxe.Exception) {
        }
    }

}

