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
package org.allbinary.gui.dialog;

import org.allbinary.thread.ARunnable;
import jre.io.File;
import org.allbinary.logic.communication.log.LogUtil;
import jre.awt.EventQueue;
import jre.awt.Frame;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import javax.swing.JDialog;
//import javax.swing.JFileChooser;
//import javax.swing.JFrame;
//import javax.swing.WindowConstants;
import org.jdesktop.layout.GroupLayout;

@:allow(org.allbinary.gui.dialog) class FileJDialog_Anon_initComponents_1 implements ActionListener {
    public var jouter : FileJDialog;
    public function new(jouter : FileJDialog) {
        this.jouter = jouter;
    }

    public function actionPerformed(evt : ActionEvent) : Void {
        jouter.jFileChooser1ActionPerformed(evt);
    }

}

