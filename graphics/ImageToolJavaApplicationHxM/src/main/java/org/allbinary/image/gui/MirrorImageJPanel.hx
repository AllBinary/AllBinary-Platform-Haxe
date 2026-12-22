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
package org.allbinary.image.gui;

//import java.awt.Graphics;
//import java.awt.image.BufferedImage;
//import java.awt.image.RenderedImage;
import jre.io.File;
//import javax.imageio.ImageIO;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.media.image.ImageProcessorInput;
import org.allbinary.media.image.ImageProcessorInputCompositeInterface;
import org.allbinary.media.image.ImageStrings;
import org.allbinary.media.image.MirrorImageUtil;
import org.allbinary.string.CommonStrings;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import javax.swing.ButtonGroup;
//import javax.swing.JButton;
//import javax.swing.JCheckBox;
//import javax.swing.JLabel;
//import javax.swing.JLayeredPane;
//import javax.swing.JPanel;
//import javax.swing.JRadioButton;
import org.jdesktop.layout.GroupLayout;
import org.jdesktop.layout.LayoutStyle;

@:allow(org.allbinary.image.gui) class MirrorImageJPanel extends JPanel implements ImageProcessorInputCompositeInterface {
    public final logUtil : LogUtil;
    private final commonStrings : CommonStrings;
    private final imageStrings : ImageStrings;
    private var imageProcessorInput : ImageProcessorInput;
    private var result : BufferedImage = null;
    public function new(imageProcessorInput : ImageProcessorInput) {
        super();
        this.logUtil = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        this.imageStrings = ImageStrings.getInstance();
        this.logUtil.putF("Starting", this, this.commonStrings.CONSTRUCTOR);
        this.initComponents();
        this.imageProcessorInput = imageProcessorInput;
    }

    public function process() : Void {
        new MirrorImageJPanel_Anon_process_1(this).start();
    }

    private function initComponents() : Void {
        jLayeredPane1 = new JLayeredPane();
        this.buttonGroup = new ButtonGroup();
        this.jPanel1 = new MirrorImageJPanel_Anon_initComponents_1(this);
        this.jPanel2 = new JPanel();
        this.horizontalJCheckBox = new JCheckBox();
        this.verticleJCheckBox = new JCheckBox();
        this.generateJButton = new JButton();
        this.renameJRadioButton = new JRadioButton();
        this.writeOverOriginalJRadioButton = new JRadioButton();
        this.jPanel3 = new JPanel();
        this.jLabel2 = new JLabel();
        var jPanel1Layout : GroupLayout = new GroupLayout(this.jPanel1);
        this.jPanel1.setLayout(jPanel1Layout);
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(GroupLayout.LEADING).add(0, 522, Short.MAX_VALUE));
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(GroupLayout.LEADING).add(0, 230, Short.MAX_VALUE));
        this.horizontalJCheckBox.setSelected(true);
        this.horizontalJCheckBox.setText("Horizontal");
        this.horizontalJCheckBox.setEnabled(false);
        this.verticleJCheckBox.setText("Verticle");
        this.verticleJCheckBox.setEnabled(false);
        this.generateJButton.setText("Generate");
        this.generateJButton.addActionListener(new MirrorImageJPanel_Anon_initComponents_2(this));
        this.renameJRadioButton.setText("Save As filename_mirror");
        this.renameJRadioButton.addActionListener(new MirrorImageJPanel_Anon_initComponents_3(this));
        this.writeOverOriginalJRadioButton.setText("Write Over Original");
        var jPanel2Layout : GroupLayout = new GroupLayout(this.jPanel2);
        this.jPanel2.setLayout(jPanel2Layout);
        jPanel2Layout.setHorizontalGroup(jPanel2Layout.createParallelGroup(GroupLayout.LEADING).add(jPanel2Layout.createSequentialGroup().addContainerGap(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).add(verticleJCheckBox).addPreferredGap(LayoutStyle.UNRELATED).add(horizontalJCheckBox).addPreferredGap(LayoutStyle.RELATED).add(writeOverOriginalJRadioButton).addPreferredGap(LayoutStyle.UNRELATED).add(renameJRadioButton).addPreferredGap(LayoutStyle.RELATED).add(generateJButton).add(37, 37, 37)));
        jPanel2Layout.setVerticalGroup(jPanel2Layout.createParallelGroup(GroupLayout.LEADING).add(jPanel2Layout.createSequentialGroup().add(jPanel2Layout.createParallelGroup(GroupLayout.BASELINE).add(horizontalJCheckBox).add(verticleJCheckBox).add(writeOverOriginalJRadioButton).add(renameJRadioButton).add(generateJButton)).addContainerGap()));
        this.jLabel2.setText("Results:");
        var jPanel3Layout : GroupLayout = new GroupLayout(this.jPanel3);
        this.jPanel3.setLayout(jPanel3Layout);
        jPanel3Layout.setHorizontalGroup(jPanel3Layout.createParallelGroup(GroupLayout.LEADING).add(jPanel3Layout.createSequentialGroup().add(jLabel2).addContainerGap(433, Short.MAX_VALUE)));
        jPanel3Layout.setVerticalGroup(jPanel3Layout.createParallelGroup(GroupLayout.LEADING).add(jLabel2));
        var layout : GroupLayout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.LEADING).add(GroupLayout.TRAILING, layout.createSequentialGroup().addContainerGap().add(jPanel3, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addContainerGap()).add(jPanel1, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).add(layout.createSequentialGroup().add(jPanel2, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addContainerGap(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.LEADING).add(layout.createSequentialGroup().add(jPanel2, GroupLayout.PREFERRED_SIZE, 25, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.RELATED).add(jPanel3, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.RELATED).add(jPanel1, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)));
    }

    private function generateJButtonActionPerformed(evt : ActionEvent) : Void {
        this.process();
    }

    private function renameJRadioButtonActionPerformed(evt : ActionEvent) : Void {
    }

    private var buttonGroup : ButtonGroup = null;
    private var generateJButton : JButton = null;
    private var horizontalJCheckBox : JCheckBox = null;
    private var jLabel2 : JLabel = null;
    private var jLayeredPane1 : JLayeredPane = null;
    private var jPanel1 : JPanel = null;
    private var jPanel2 : JPanel = null;
    private var jPanel3 : JPanel = null;
    private var renameJRadioButton : JRadioButton = null;
    private var verticleJCheckBox : JCheckBox = null;
    private var writeOverOriginalJRadioButton : JRadioButton = null;
    public function getImageProcessorInput() : ImageProcessorInput {
        return this.imageProcessorInput;
    }

    public function setImageProcessorInput(imageProcessorInput : ImageProcessorInput) : Void {
        this.imageProcessorInput = imageProcessorInput;
    }

}

