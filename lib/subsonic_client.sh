#!/bin/bash
source "$HOME/.config/L.sh/settings.sh"

SALT="$(tr -dc A-Za-z0-9 </dev/urandom | head -c 10 | tr -d '[:blank:]' ; echo)"
T_PARAMETER="$(echo -n "${SUBSONIC_PASSWORD}${SALT}" | md5sum | tr -d '[:blank:]|-' )"

COMMON_PARAMETERS="?v=$SUBSONIC_CLIENT_VERSION&c=$SUBSONIC_CLIENT_NAME&f=json&s=$SALT&t=$T_PARAMETER&u=$SUBSONIC_USERNAME"

# get tracks from playlist
QUERY_TRACKS_FROM_PLAYLIST="https://$SUBSONIC_API_ENDPOINT/getPlaylist$COMMON_PARAMETERS&id="
# get tracks from album
QUERY_TRACKS_FROM_ALBUM="https://$SUBSONIC_API_ENDPOINT/getAlbum$COMMON_PARAMETERS&id="
# get tracks from genre
QUERY_TRACKS_FROM_GENRE="https://$SUBSONIC_API_ENDPOINT/getSongsByGenre$COMMON_PARAMETERS&count=500&genre="
# get albums from artist
QUERY_ALBUM_FROM_ARTIST="https://$SUBSONIC_API_ENDPOINT/getArtist$COMMON_PARAMETERS&id="
# list artists
QUERY_LIST_ARTISTS="https://$SUBSONIC_API_ENDPOINT/getArtists$COMMON_PARAMETERS&size=500&type=random"
# list albums
QUERY_LIST_ALBUMS="https://$SUBSONIC_API_ENDPOINT/getAlbumList$COMMON_PARAMETERS&size=500&type=random"
# list genres
QUERY_LIST_GENRES="https://$SUBSONIC_API_ENDPOINT/getGenres$COMMON_PARAMETERS"
# list playlists
QUERY_LIST_PLAYLISTS="https://$SUBSONIC_API_ENDPOINT/getPlaylists$COMMON_PARAMETERS"
# list tracks
QUERY_LIST_TRACKS="https://$SUBSONIC_API_ENDPOINT/getRandomSongs$COMMON_PARAMETERS&size=500"
# get lyrics
QUERY_LYRICS_FROM_TRACK="https://$SUBSONIC_API_ENDPOINT/getLyrics$COMMON_PARAMETERS"
# stream track
QUERY_STREAM_TRACK="https://$SUBSONIC_API_ENDPOINT/stream$COMMON_PARAMETERS&id="

function urlencode() {
    # urlencode <string>
    echo "$1" | sed 's/ /%20/g'
}

function query(){
  curl -s "https://$SUBSONIC_API_ENDPOINT/$1?v=$SUBSONIC_CLIENT_VERSION&c=$SUBSONIC_CLIENT_NAME&f=json&$2"
}


function get_tracks(){
    curl -s "$QUERY_LIST_TRACKS" | jq -r '."subsonic-response".randomSongs.song[] | "\( .id)|\(.title)"'
}

function get_genres(){
  curl -s "$QUERY_LIST_GENRES"  | jq -r '."subsonic-response".genres.genre[].value'
}
function get_artists(){
  curl -s "$QUERY_LIST_ARTISTS"
}

function get_albums(){
  curl -s -L "$QUERY_LIST_ALBUMS"
}

function get_playlists(){
  curl -s "$QUERY_LIST_PLAYLISTS"  | jq -r '."subsonic-response".playlists.playlist[] | "\( .id)|\(.name)"'
}

function get_tracks_from_album(){
  album="$1"
  curl -s "$QUERY_TRACKS_FROM_ALBUM$album"
}

function get_tracks_from_genre(){
  genre="$(echo $1 | tr ' ' '+')"
  #genre="$1"
  curl -s "$QUERY_TRACKS_FROM_GENRE$genre" | jq -r '."subsonic-response".songsByGenre.song[].id'
}

function get_albums_from_artist(){
  artist="$1"
  curl -s "$QUERY_ALBUM_FROM_ARTIST$artist"
}

function get_tracks_from_playlist(){
  playlist="$1"
  curl -s "$QUERY_TRACKS_FROM_PLAYLIST$playlist" | jq -r '."subsonic-response".playlist.entry[].id'
}

function get_lyrics_from_tracklist(){
  artist="$( urlencode "$1" )"
  title="$( urlencode "$2" )"
  curl -s "$QUERY_LYRICS_FROM_TRACK&artist=$artist&title=$title"
}

function get_tracks_from_artist(){
  artist="$1"
  get_albums_from_artist $artist | jq -r '."subsonic-response".artist.album[].id' | while read id; do
    get_tracks_from_album "$id"
  done
}

function stream_track(){
track="$1"
echo "$QUERY_STREAM_TRACK$track"
}



