# Upload To GitHub

If you want GitHub Actions to build the ISO for you, the fastest path is to upload this folder to a GitHub repository and run the workflow.

## Option 1: Upload with the GitHub website

1. Open [GitHub](https://github.com/) and sign in
2. Click `New repository`
3. Create an empty repository, for example `nova12-iso`
4. Open the new repository page
5. Click `uploading an existing file`
6. Drag the entire contents of `G:\Windows12` into the browser window
7. Wait for the upload list to finish
8. Commit the files to the default branch

After the upload:

1. Open the `Actions` tab
2. Open `Build Nova12 ISO`
3. Click `Run workflow`
4. Wait for the build to finish
5. Download the `nova12-amd64` artifact

## Option 2: Upload with GitHub Desktop

1. Install GitHub Desktop
2. Choose `Add an Existing Repository from your Hard Drive`
3. If `G:\Windows12` is not a Git repository yet, let GitHub Desktop initialize it
4. Publish the repository to GitHub
5. Open the repository on GitHub and run the workflow from the `Actions` tab

## Notes

- The workflow file is `.github/workflows/build-iso.yml`
- The ISO artifact is kept for 14 days by default
- Re-running the workflow after a design change will produce a fresh ISO
