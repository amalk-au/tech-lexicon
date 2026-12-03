# Ubuntu Terminal Customization

-   **Figlet** – Generates ASCII text banners.
-   **Fastfetch** – Displays system information.
-   **Cowsay** – Displays ASCII animals with messages.

Install everything through Ubuntu's official APT repositories rather than downloading random scripts or binaries.

## 1\. Update Ubuntu

```
sudo apt update
```

## 2\. Install the packages

```
sudo apt install -y figlet fastfetch cowsay
```

Verify installation:

```
figlet "Hello"
fastfetch
cowsay "Welcome, Amal!"
```

## 3\. Configure terminal startup

Back up your existing Bash configuration:

```
cp ~/.bashrc ~/.bashrc.backup
```

Open it:

```
nano ~/.bashrc
```

Add this at the bottom:

```
# Custom Terminal Startup
if [[ $- == *i* ]]; then
    clear

    # ASCII Banner
    figlet "UBUNTU"

    echo ""

    # System Information
    fastfetch

    echo ""

    # Random ASCII Cow Message
    cowsay -f tux "Welcome back, Amal!"
fi
```

Save with `Ctrl + O`, press `Enter`, then exit with `Ctrl + X`.

## 4\. Apply configuration

```
source ~/.bashrc
```

Close and reopen your terminal to see the result.

## 5\. Optional: Customize your ASCII art

Try different fonts:

```
figlet -f slant "UBUNTU"
figlet -f big "DEVELOPER"
figlet -f small "WELCOME"
```

Explore different cows:

```
cowsay -l
```

Try:

```
cowsay -f dragon "Hello developer!"
cowsay -f tux "Linux forever!"
cowsay -f stegosaurus "Stay curious!"
```

## 6\. Security considerations

For a minimal, security-conscious setup:

-   Install packages through Ubuntu's official APT repositories.
-   Keep Ubuntu updated with `sudo apt update && sudo apt upgrade`.
-   Avoid piping remote installation scripts directly into `bash`.
-   Avoid downloading executables from unofficial websites.
-   Check package origins with:

```
apt policy figlet fastfetch cowsay
```

**That's it.** Three lightweight packages, no third-party repositories, no external installation scripts, and a customized terminal every time you open it.