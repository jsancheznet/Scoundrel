@echo off
REM Builds assets\Textures\atlas.jpg from the separate card images.
REM Needs ImageMagick 7 (magick.exe on the PATH). The slot order must match game::LoadDungeon() and CardAtlasUv():
REM slot 0 is the back, then Clubs 2-A, Spades 2-A, Diamonds 2-10, Hearts 2-10, 8 columns x 6 rows.

pushd "%~dp0.."

set T=assets\Textures

magick montage ^
 %T%\Scoundrel-Back.jpg ^
 %T%\Scoundrel-Clubs-2.jpg ^
 %T%\Scoundrel-Clubs-3.jpg ^
 %T%\Scoundrel-Clubs-4.jpg ^
 %T%\Scoundrel-Clubs-5.jpg ^
 %T%\Scoundrel-Clubs-6.jpg ^
 %T%\Scoundrel-Clubs-7.jpg ^
 %T%\Scoundrel-Clubs-8.jpg ^
 %T%\Scoundrel-Clubs-9.jpg ^
 %T%\Scoundrel-Clubs-10.jpg ^
 %T%\Scoundrel-Clubs-J.jpg ^
 %T%\Scoundrel-Clubs-Q.jpg ^
 %T%\Scoundrel-Clubs-K.jpg ^
 %T%\Scoundrel-Clubs-A.jpg ^
 %T%\Scoundrel-Spades-2.jpg ^
 %T%\Scoundrel-Spades-3.jpg ^
 %T%\Scoundrel-Spades-4.jpg ^
 %T%\Scoundrel-Spades-5.jpg ^
 %T%\Scoundrel-Spades-6.jpg ^
 %T%\Scoundrel-Spades-7.jpg ^
 %T%\Scoundrel-Spades-8.jpg ^
 %T%\Scoundrel-Spades-9.jpg ^
 %T%\Scoundrel-Spades-10.jpg ^
 %T%\Scoundrel-Spades-J.jpg ^
 %T%\Scoundrel-Spades-Q.jpg ^
 %T%\Scoundrel-Spades-K.jpg ^
 %T%\Scoundrel-Spades-A.jpg ^
 %T%\Scoundrel-Diamonds-2.jpg ^
 %T%\Scoundrel-Diamonds-3.jpg ^
 %T%\Scoundrel-Diamonds-4.jpg ^
 %T%\Scoundrel-Diamonds-5.jpg ^
 %T%\Scoundrel-Diamonds-6.jpg ^
 %T%\Scoundrel-Diamonds-7.jpg ^
 %T%\Scoundrel-Diamonds-8.jpg ^
 %T%\Scoundrel-Diamonds-9.jpg ^
 %T%\Scoundrel-Diamonds-10.jpg ^
 %T%\Scoundrel-Hearts-2.jpg ^
 %T%\Scoundrel-Hearts-3.jpg ^
 %T%\Scoundrel-Hearts-4.jpg ^
 %T%\Scoundrel-Hearts-5.jpg ^
 %T%\Scoundrel-Hearts-6.jpg ^
 %T%\Scoundrel-Hearts-7.jpg ^
 %T%\Scoundrel-Hearts-8.jpg ^
 %T%\Scoundrel-Hearts-9.jpg ^
 %T%\Scoundrel-Hearts-10.jpg ^
 -geometry 411x561!+0+0 -tile 8x6 -background black -quality 92 ^
 %T%\atlas.jpg

if errorlevel 1 (
   popd
   exit /b 1
)

echo Wrote %T%\atlas.jpg
popd
