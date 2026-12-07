import type {ReactNode} from "react";

function decodeText(value:string){return value.replace(/\\([\\*_#])/g,"$1").replace(/&#(x[0-9a-f]+|[0-9]+);/gi,(_,n)=>String.fromCharCode(parseInt(n[0].toLowerCase()==="x"?n.slice(1):n,n[0].toLowerCase()==="x"?16:10))).replace(/&amp;/g,"&").replace(/&lt;/g,"<").replace(/&gt;/g,">");}
function inline(source:string):ReactNode[]{
 const text=decodeText(source).replace(/\s{2,}$/,""),parts:ReactNode[]=[];
 const re=/(\[[^\]]+\]\(https?:\/\/[^)\s]+\)|\*{2,3}[^*\n]+\*{2,3}|_{2}[^_\n]+_{2}|(?<!\*)\*[^*\n]+\*(?!\*)|(?<!_)_[^_\n]+_(?!_)|\x60[^\x60\n]+\x60)/g;
 let last=0,m:RegExpExecArray|null,index=0;
 while((m=re.exec(text))){
  if(m.index>last)parts.push(text.slice(last,m.index));
  const token=m[0];let node:ReactNode;
  const link=token.match(/^\[([^\]]+)\]\((https?:\/\/[^)\s]+)\)$/);
  if(link)node=<a href={link[2]} target="_blank" rel="noreferrer">{link[1]}</a>;
  else if(token.startsWith("\x60"))node=<code>{token.slice(1,-1)}</code>;
  else if(token.startsWith("***"))node=<strong><em>{token.slice(3).replace(/\*{2,3}$/,"")}</em></strong>;
  else if(token.startsWith("**")||token.startsWith("__"))node=<strong>{token.slice(2).replace(/(?:\*{2,3}|__|\*)$/,"")}</strong>;
  else if(token.startsWith("*")||token.startsWith("_"))node=<em>{token.slice(1,-1)}</em>;
  else node=token;
  parts.push(<span key={index++}>{node}</span>);last=re.lastIndex;
 }
 if(last<text.length)parts.push(text.slice(last));
 return parts;
}
const clean=(s:string)=>s.trim().replace(/^\s{0,3}#{1,6}\s+/,"").replace(/\s+#+\s*$/,"").trim();
const isRule=(s:string)=>/^\s*(?:-{3,}|_{3,}|\*{3,})\s*$/.test(s);
const isTableRule=(s:string)=>/^\s*\|?\s*:?-{3,}:?\s*(?:\|\s*:?-{3,}:?\s*)+\|?\s*$/.test(s);
const cells=(s:string)=>s.trim().replace(/^\|/,"").replace(/\|$/,"").split("|").map(x=>x.trim().replace(/^:?-{3,}:?$/,""));
export default function Editorial({body,title}:{body:string;title?:string}){
 const normalized=decodeText(String(body||"")).replace(/\r/g,"").replace(/\\n/g,"\n");
 const lines=normalized.split("\n"),nodes:ReactNode[]=[];let i=0,key=0,paragraphs=0;
 const addParagraph=(parts:string[])=>{if(!parts.length)return;nodes.push(<p className={paragraphs++===0?"editorial-lead":""} key={key++}>{parts.map((x,n)=><span key={n}>{n>0?" ":""}{inline(x)}</span>)}</p>)};
 while(i<lines.length){
  const raw=lines[i],s=raw.trim();if(!s){i++;continue}
  if(isRule(s)){nodes.push(<hr key={key++}/>);i++;continue}
  const h=s.match(/^(#{1,6})\s+(.+)$/);
  if(h){const text=clean(h[2]);if(!(h[1].length===1&&title&&text.toLowerCase()===title.trim().toLowerCase())){const level=Math.min(h[1].length+1,4),Tag=("h"+level) as "h2"|"h3"|"h4";nodes.push(<Tag className={level===2?"editorial-section-title":"editorial-subtitle"} key={key++}>{inline(text)}</Tag>)}i++;continue}
  if(i+1<lines.length&&s.includes("|")&&isTableRule(lines[i+1].trim())){
   const head=cells(s);i+=2;const rows:string[][]=[];
   while(i<lines.length&&lines[i].trim().includes("|")&&lines[i].trim()){rows.push(cells(lines[i]));i++}
   nodes.push(<div className="editorial-table-wrap" key={key++}><table className="editorial-table"><thead><tr>{head.map((c,n)=><th key={n}>{inline(c)}</th>)}</tr></thead><tbody>{rows.map((r,n)=><tr key={n}>{head.map((_,j)=><td key={j}>{inline(r[j]||"—")}</td>)}</tr>)}</tbody></table></div>);continue;
  }
  if(/^>\s?/.test(s)){const q:string[]=[];while(i<lines.length&&/^\s*>/.test(lines[i]))q.push(lines[i++].replace(/^\s*>\s?/,""));nodes.push(<blockquote key={key++}>{q.map((x,n)=><p key={n}>{inline(x)}</p>)}</blockquote>);continue}
  if(/^\s*[-*+]\s+/.test(raw)){const items:string[]=[];while(i<lines.length&&/^\s*[-*+]\s+/.test(lines[i]))items.push(lines[i++].replace(/^\s*[-*+]\s+/,""));nodes.push(<ul key={key++}>{items.map((x,n)=><li key={n}>{inline(x)}</li>)}</ul>);continue}
  if(/^\s*\d+[.)]\s+/.test(raw)){const items:string[]=[];while(i<lines.length&&/^\s*\d+[.)]\s+/.test(lines[i]))items.push(lines[i++].replace(/^\s*\d+[.)]\s+/,""));nodes.push(<ol key={key++}>{items.map((x,n)=><li key={n}>{inline(x)}</li>)}</ol>);continue}
  const para=[s];i++;while(i<lines.length&&lines[i].trim()&&!/^(#{1,6})\s+/.test(lines[i].trim())&&!isRule(lines[i].trim())&&!/^[^\n]*\|[^\n]*$/.test(lines[i].trim())&&!/^\s*(?:[-*+]\s+|\d+[.)]\s+|>)/.test(lines[i]))para.push(lines[i++].trim());
  addParagraph(para);
 }
 return <article className="editorial-render">{nodes}</article>
}
