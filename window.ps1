Add-Type -AssemblyName System.Windows.Forms, System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = 'Rectangle Demo'
$form.ClientSize = '300,200'
$form.StartPosition = 'CenterScreen'
$form.BackColor = [System.Drawing.Color]::White

# Paint handler: draw a rectangle
$form.Add_Paint({
    param($sender, $e)
    $g = $e.Graphics

    # You can also use any other brush or pen colour
    $pen = [System.Drawing.Pen]::new([System.Drawing.Color]::Red, 2)

    # Coordinates: X, Y, Width, Height
    $g.DrawRectangle($pen, 50, 40, 200, 120)
})

$form.ShowDialog()
