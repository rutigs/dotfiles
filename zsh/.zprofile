eval "$(/opt/homebrew/bin/brew shellenv)"

export CLAUDE_CODE_DISABLE_ALTERNATE_SCREEN=1

alias vim=nvim
alias k=kubectl
alias proj='cd /Users/nrutigliano/projects'
alias clean_branches='git branch | grep -vE "main|master|\*" | xargs -I{} git branch -D {}'

function nodes() {
  kubectl get nodes "$@" -o go-template='{{printf "%-45s %-35s %-15s %-20s %s\n" "NAME" "POOL" "INSTANCETYPE" "TAINT_EFFECT" "TAINT_KEY"}}{{range .items}}{{$p := or (index .metadata.labels "karpenter.sh/nodepool") (index .metadata.labels "scaler.titus.netflix.com/resource-pool") "<none>"}}{{$t := or (index .metadata.labels "node.kubernetes.io/instance-type") "<none>"}}{{$e := ""}}{{$k := ""}}{{range .spec.taints}}{{if $e}}{{$e = printf "%s,%s" $e .effect}}{{$k = printf "%s,%s" $k .key}}{{else}}{{$e = .effect}}{{$k = .key}}{{end}}{{end}}{{if not $e}}{{$e = "<none>"}}{{$k = "<none>"}}{{end}}{{printf "%-45s %-35s %-15s %-20s %s\n" .metadata.name $p $t $e $k}}{{end}}'
}

function kge() {
	kubectl -n $1 get event --field-selector involvedObject.name=$2
}

function kgl() {
    if [[ $# -ne 1 ]]; then
	    kubectl get event --sort-by='.lastTimestamp'
    else
	    kubectl -n $1 get event --sort-by='.lastTimestamp'
    fi
}

function kgs() {
	if [[ $# -ne 1 ]]; then
		echo "Supply a node!"
	else
		kubectl get node $1 -o json | jq -r '.status.conditions[] | select(.status == "Unknown" or .status == "True")'
	fi
}

function sshall() {
    if [[ $# -ne 2 ]]; then
        echo "Supply some filter and command"
    else
        kubectx | grep $1 | xargs -I{} kubectl --context={} get nodes -o name --no-headers | grep -e "i-*" | cut -d '/' -f2 | xargs -I{} ssh -q root@{} $2
    fi
}

function finder() {
	open .
}

function fix_ff() {
	sudo chown -R nrutigliano:staff Firefox.app
}

source <(fzf --zsh)

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

POWERLEVEL9K_KUBECONTEXT_SHOW_ON_COMMAND='kubectl|helm|kubens|kubectx'
