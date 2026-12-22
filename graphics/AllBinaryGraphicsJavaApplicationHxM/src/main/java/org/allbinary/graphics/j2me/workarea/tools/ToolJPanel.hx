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

@:allow(org.allbinary.graphics.j2me.workarea.tools) class ToolJPanel extends JPanel {
    public function new() {
        super();
        this.initComponents();
    }

    private function initComponents() : Void {
        lineJButton = new JButton();
        this.rectJButton = new JButton();
        this.arcJButton = new JButton();
        this.stringJButton = new JButton();
        this.charJButton = new JButton();
        this.roundRectJButton = new JButton();
        this.imageJButton = new JButton();
        this.fillArcJButton = new JButton();
        this.fillRectJButton = new JButton();
        this.fillRoundRectJButton = new JButton();
        this.dottedLineJButton = new JButton();
        this.dottedRectButton = new JButton();
        this.dottedArcJButton = new JButton();
        this.dottedFillRectJButton = new JButton();
        this.dottedFillArcJButton = new JButton();
        this.dottedFillRountRectJButton = new JButton();
        this.colorJPanel = new JPanel();
        this.colorJList = new JList();
        this.setLayout(new GridLayout(17, 1));
        lineJButton.setFont(new Font("Dialog", 0, 10));
        lineJButton.setText(LinesGraphicItem.getStaticName());
        lineJButton.addMouseListener(new ToolJPanel_Anon_initComponents_1(this));
        add(this.lineJButton);
        this.rectJButton.setFont(new Font("Dialog", 0, 10));
        this.rectJButton.setText("Rect");
        this.rectJButton.addMouseListener(new ToolJPanel_Anon_initComponents_2(this));
        add(this.rectJButton);
        this.arcJButton.setFont(new Font("Dialog", 0, 10));
        this.arcJButton.setText("Arc");
        this.arcJButton.addMouseListener(new ToolJPanel_Anon_initComponents_3(this));
        add(this.arcJButton);
        this.stringJButton.setFont(new Font("Dialog", 0, 10));
        this.stringJButton.setText("String");
        this.stringJButton.addMouseListener(new ToolJPanel_Anon_initComponents_4(this));
        add(this.stringJButton);
        this.charJButton.setFont(new Font("Dialog", 0, 10));
        this.charJButton.setText("Char");
        this.charJButton.addMouseListener(new ToolJPanel_Anon_initComponents_5(this));
        add(this.charJButton);
        this.roundRectJButton.setFont(new Font("Dialog", 0, 10));
        this.roundRectJButton.setText("Round Rect");
        this.roundRectJButton.addMouseListener(new ToolJPanel_Anon_initComponents_6(this));
        add(this.roundRectJButton);
        this.imageJButton.setFont(new Font("Dialog", 0, 10));
        this.imageJButton.setText("Image");
        this.imageJButton.addMouseListener(new ToolJPanel_Anon_initComponents_7(this));
        add(this.imageJButton);
        this.fillArcJButton.setFont(new Font("Dialog", 0, 10));
        this.fillArcJButton.setText("Fill Arc");
        this.fillArcJButton.addMouseListener(new ToolJPanel_Anon_initComponents_8(this));
        add(this.fillArcJButton);
        this.fillRectJButton.setFont(new Font("Dialog", 0, 10));
        this.fillRectJButton.setText("Fill Rect");
        this.fillRectJButton.addMouseListener(new ToolJPanel_Anon_initComponents_9(this));
        add(this.fillRectJButton);
        this.fillRoundRectJButton.setFont(new Font("Dialog", 0, 10));
        this.fillRoundRectJButton.setText("Fill Rnd Rect");
        this.fillRoundRectJButton.addMouseListener(new ToolJPanel_Anon_initComponents_10(this));
        add(this.fillRoundRectJButton);
        this.dottedLineJButton.setFont(new Font("Dialog", 0, 10));
        this.dottedLineJButton.setText("Dot Line");
        this.dottedLineJButton.addMouseListener(new ToolJPanel_Anon_initComponents_11(this));
        add(this.dottedLineJButton);
        this.dottedRectButton.setFont(new Font("Dialog", 0, 10));
        this.dottedRectButton.setText("Dot Rect");
        this.dottedRectButton.addMouseListener(new ToolJPanel_Anon_initComponents_12(this));
        add(this.dottedRectButton);
        this.dottedArcJButton.setFont(new Font("Dialog", 0, 10));
        this.dottedArcJButton.setText("Dot Arc");
        this.dottedArcJButton.addMouseListener(new ToolJPanel_Anon_initComponents_13(this));
        add(this.dottedArcJButton);
        this.dottedFillRectJButton.setFont(new Font("Dialog", 0, 10));
        this.dottedFillRectJButton.setText("Dot Fill Rect");
        this.dottedFillRectJButton.addMouseListener(new ToolJPanel_Anon_initComponents_14(this));
        add(this.dottedFillRectJButton);
        this.dottedFillArcJButton.setFont(new Font("Dialog", 0, 10));
        this.dottedFillArcJButton.setText("Dot Fill Arc");
        this.dottedFillArcJButton.addMouseListener(new ToolJPanel_Anon_initComponents_15(this));
        add(this.dottedFillArcJButton);
        this.dottedFillRountRectJButton.setFont(new Font("Dialog", 0, 10));
        this.dottedFillRountRectJButton.setText("Dot Fill Rnd Rect");
        this.dottedFillRountRectJButton.addMouseListener(new ToolJPanel_Anon_initComponents_16(this));
        add(this.dottedFillRountRectJButton);
        this.colorJPanel.setLayout(new GridLayout(1, 1));
        this.colorJPanel.add(this.colorJList);
        add(this.colorJPanel);
    }

    private function dottedFillRountRectJButtonMousePressed(evt : MouseEvent) : Void {
        ToolFactory.getInstance().setSelectedTool(this.dottedFillRountRectJButton.getText());
    }

    private function dottedFillArcJButtonMousePressed(evt : MouseEvent) : Void {
        ToolFactory.getInstance().setSelectedTool(this.dottedFillArcJButton.getText());
    }

    private function dottedFillRectJButtonMousePressed(evt : MouseEvent) : Void {
        ToolFactory.getInstance().setSelectedTool(this.dottedFillRectJButton.getText());
    }

    private function dottedArcJButtonMousePressed(evt : MouseEvent) : Void {
        ToolFactory.getInstance().setSelectedTool(this.dottedArcJButton.getText());
    }

    private function dottedRectButtonMousePressed(evt : MouseEvent) : Void {
        ToolFactory.getInstance().setSelectedTool(this.dottedRectButton.getText());
    }

    private function dottedLineJButtonMousePressed(evt : MouseEvent) : Void {
        ToolFactory.getInstance().setSelectedTool(this.dottedLineJButton.getText());
    }

    private function fillRoundRectJButtonMousePressed(evt : MouseEvent) : Void {
        ToolFactory.getInstance().setSelectedTool(this.fillRoundRectJButton.getText());
    }

    private function fillRectJButtonMousePressed(evt : MouseEvent) : Void {
        ToolFactory.getInstance().setSelectedTool(this.fillRectJButton.getText());
    }

    private function fillArcJButtonMousePressed(evt : MouseEvent) : Void {
        ToolFactory.getInstance().setSelectedTool(this.fillArcJButton.getText());
    }

    private function imageJButtonMousePressed(evt : MouseEvent) : Void {
        ToolFactory.getInstance().setSelectedTool(this.imageJButton.getText());
    }

    private function roundRectJButtonMousePressed(evt : MouseEvent) : Void {
        ToolFactory.getInstance().setSelectedTool(this.roundRectJButton.getText());
    }

    private function charJButtonMousePressed(evt : MouseEvent) : Void {
        ToolFactory.getInstance().setSelectedTool(this.charJButton.getText());
    }

    private function stringJButtonMousePressed(evt : MouseEvent) : Void {
        ToolFactory.getInstance().setSelectedTool(this.stringJButton.getText());
    }

    private function arcJButtonMousePressed(evt : MouseEvent) : Void {
        ToolFactory.getInstance().setSelectedTool(this.arcJButton.getText());
    }

    private function rectJButtonMouseClicked(evt : MouseEvent) : Void {
        ToolFactory.getInstance().setSelectedTool(this.rectJButton.getText());
    }

    private function lineJButtonMouseClicked(evt : MouseEvent) : Void {
        ToolFactory.getInstance().setSelectedTool(this.lineJButton.getText());
    }

    private var arcJButton : JButton = null;
    private var charJButton : JButton = null;
    private var colorJList : JList = null;
    private var colorJPanel : JPanel = null;
    private var dottedArcJButton : JButton = null;
    private var dottedFillArcJButton : JButton = null;
    private var dottedFillRectJButton : JButton = null;
    private var dottedFillRountRectJButton : JButton = null;
    private var dottedLineJButton : JButton = null;
    private var dottedRectButton : JButton = null;
    private var fillArcJButton : JButton = null;
    private var fillRectJButton : JButton = null;
    private var fillRoundRectJButton : JButton = null;
    private var imageJButton : JButton = null;
    private var lineJButton : JButton = null;
    private var rectJButton : JButton = null;
    private var roundRectJButton : JButton = null;
    private var stringJButton : JButton = null;
}

