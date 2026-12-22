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

import org.allbinary.thread.ARunnable;
import jre.util.HashMap;
import org.allbinary.gui.dialog.HashMapJDialogListenerInterface;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import jre.awt.EventQueue;
import jre.awt.Frame;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import java.awt.event.WindowAdapter;
import jre.awt.event.WindowEvent;
//import javax.swing.GroupLayout;
//import javax.swing.JButton;
//import javax.swing.JDialog;
//import javax.swing.JFrame;
//import javax.swing.JLabel;
//import javax.swing.JPanel;
//import javax.swing.JTextField;
//import javax.swing.LayoutStyle;
//import javax.swing.WindowConstants;

@:allow(org.allbinary.graphics.j2me.dialog) class RotateJDialog_Anon_main_1 extends ARunnable {
    public function new() {
        super();
    }

    public override function run() : Void {
        var dialog : RotateJDialog = new RotateJDialog(new JFrame(), true);
        dialog.addWindowListener(new RJD_Anon_main_1_Anon_main_1_Anon_0y401d5());
        dialog.setVisible(true);
    }

}

