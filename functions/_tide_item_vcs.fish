function _tide_item_vcs
  _tide_item_jj; and return
  type -q git; or return 1
  _tide_location_color=(set_color $tide_git_color_branch) _tide_item_git
end
