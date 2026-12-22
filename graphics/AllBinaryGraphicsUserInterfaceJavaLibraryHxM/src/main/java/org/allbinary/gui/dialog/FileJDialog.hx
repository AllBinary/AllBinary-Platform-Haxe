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

@:allow(org.allbinary.gui.dialog) class FileJDialog extends JDialog {
    public var logUtil : LogUtil;
    private var finishedListenerInterface : FileJDialogListenerInterface = null;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(FileJDialog);
        if (args.length == 0) {
            super();
        this.logUtil = LogUtil.getInstance();
            this._newFileJDialog0();
        }
        else if (args.length == 2) {
            final parent : Frame = args[0];
            final modal : Bool = args[1];
            super(parent, modal);
        this.logUtil = LogUtil.getInstance();
            this._newFileJDialog1(parent, modal);
        }
    }

    private function _newFileJDialog0() : Void {
        this.initComponents();
        this.getJFileChooser1().setMultiSelectionEnabled(true);
    }

    private function _newFileJDialog1(parent : Frame, modal : Bool) : Void {
        this.initComponents();
        this.getJFileChooser1().setMultiSelectionEnabled(true);
    }

    public function addFinishedListener(finishedListenerInterface : FileJDialogListenerInterface) : Void {
        this.finishedListenerInterface = finishedListenerInterface;
    }

    private function initComponents() : Void {
        this.jFileChooser1 = new JFileChooser();
        setDefaultCloseOperation(WindowConstants.DISPOSE_ON_CLOSE);
        this.jFileChooser1.addActionListener(new FileJDialog_Anon_initComponents_1(this));
        var layout : GroupLayout = new GroupLayout(getContentPane());
        getContentPane().setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.LEADING).add(GroupLayout.TRAILING, layout.createSequentialGroup().addContainerGap(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).add(jFileChooser1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addContainerGap()));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.LEADING).add(layout.createSequentialGroup().addContainerGap().add(jFileChooser1, GroupLayout.PREFERRED_SIZE, 357, GroupLayout.PREFERRED_SIZE).addContainerGap(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)));
        pack();
    }

    private function jFileChooser1ActionPerformed(evt : ActionEvent) : Void {
        this.logUtil.putF("Starting Action Command: " + evt.getActionCommand(), this, "ActionPerformed");
        var files : haxe.ds.Vector<File> = this.getJFileChooser1().getSelectedFiles();
        if (evt.getActionCommand() == this.getJFileChooser1().CANCEL_SELECTION) {
            this.setVisible(false);
        }
        if (evt.getActionCommand() == this.getJFileChooser1().APPROVE_SELECTION) {
            if (files != null && files.length > 0) {
                this.finishedListenerInterface.onFiles(files);
            }
        }
    }

    public static function main(args : haxe.ds.Vector<String>) : Void {
        EventQueue.invokeLater(new FileJDialog_Anon_main_1());
    }

    public function getJFileChooser1() : JFileChooser {
        return this.jFileChooser1;
    }

    public function setJFileChooser1(jFileChooser1 : JFileChooser) : Void {
        this.jFileChooser1 = jFileChooser1;
    }

    private var jFileChooser1 : JFileChooser = null;
}

