import type {ReactNode} from "react";

function inline(text:string):ReactNode[]{
 const parts:ReactNode[]=[];const re=/\*\*\*(.+?)\*\*\*|\*\*(.+?)\*\*|__(.+?)__|(?<!\*)\*([^*\n]+)\*(?!\*)|_(.+?)_|\`([^\`]+)\`/g;let last=0,m:RegExpExecArray|null;
 const parts:ReactNode[]=[];const re=/\*\*\*(.+?)\*\*|\*\*\*(.+?)\*\*\*|\*\*(.+?)\*\*|__(.+?)__|(?<!\*)\*([^*\n]+)\*(?!\*)|_(.+?)_|`([^`]+)`/g;let last=0,m:RegExpExecArray|null; while((m=re.exec(text))){if(m.index>last)parts.push(text.slice(last,m.index));const value=m[1]||m[2]||m[3]||m[4]||m[5]||m[6]||m[7];if(m[1]||m[2]||m[3]||m[4])parts.push(<strong>{value}</strong>);else if(m[5]||m[6])parts.push(<em>{value}</em>);else parts.push(<code>{value}</code>);last=re.lastIndex}
 if(last<text.length)parts.push(text.slice(last));return parts;
}
export default function Editorial({body,title}:{body:string;title?:string}){
 const lines=String(body||"").replace(/\r/g,"").split("\n"),nodes:ReactNode[]=[];let i=0,key=0;
 const isHr=(s:string)=>/^\s*(?:---+|___+|\*{3,}\s*)\s*$/.test(s);
 while(i<lines.length){const raw=lines[i],s=raw.trim();if(!s){i++;continue}
  if(isHr(s)){nodes.push(<hr key={key++}/>);i++;continue}
  const h=s.match(/^(#{1,6})\s+(.+)$/);if(h){const text=h[2].replace(/\s+#+$/,"").trim();if(!(h[1].length===1&&title&&text.toLowerCase()===title.trim().toLowerCase())){const Tag=("h"+Math.min(h[1].length+1,4)) as "h2"|"h3"|"h4";nodes.push(<Tag className={h[1].length===1?"editorial-section-title":"editorial-subtitle"} key={key++}>{inline(text)}</Tag>)}i++;continue}
  if(/^>\s?/.test(s)){const q:string[]=[];while(i<lines.length&&/^\s*>/.test(lines[i]))q.push(lines[i++].replace(/^\s*>\s?/,""));nodes.push(<blockquote key={key++}>{q.map((x,n)=><p key={n}>{inline(x)}</p>)}</blockquote>);continue}
  if(/^\s*[-*+]\s+/.test(raw)){const items:string[]=[];while(i<lines.length&&/^\s*[-*+]\s+/.test(lines[i]))items.push(lines[i++].replace(/^\s*[-*+]\s+/,""));nodes.push(<ul key={key++}>{items.map((x,n)=><li key={n}>{inline(x)}</li>)}</ul>);continue}
  if(/^\s*\d+[.)]\s+/.test(raw)){const items:string[]=[];while(i<lines.length&&/^\s*\d+[.)]\s+/.test(lines[i]))items.push(lines[i++].replace(/^\s*\d+[.)]\s+/,""));nodes.push(<ol key={key++}>{items.map((x,n)=><li key={n}>{inline(x)}</li>)}</ol>);continue}
  const para=[s];i++;while(i<lines.length&&lines[i].trim()&&!/^(#{1,6})\s+/.test(lines[i].trim())&&!isHr(lines[i].trim())&&!/^\s*(?:[-*+]\s+|\d+[.)]\s+|>)/.test(lines[i]))para.push(lines[i++].trim());nodes.push(<p key={key++}>{para.map((x,n)=><span key={n}>{n>0?" ":""}{inline(x)}</span>)}</p>);
 }
 return <article className="editorial-render">{nodes}</article>
}
