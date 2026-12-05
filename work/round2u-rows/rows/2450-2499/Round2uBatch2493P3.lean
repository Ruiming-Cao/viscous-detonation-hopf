import Round2uBatch2493Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2493G144 : Budget r2493Packed 2493 r2493Den 2304 16 1 := by decide +kernel
private theorem r2493G145 : Budget r2493Packed 2493 r2493Den 2320 16 1 := by decide +kernel
private theorem r2493G146 : Budget r2493Packed 2493 r2493Den 2336 16 1 := by decide +kernel
private theorem r2493G147 : Budget r2493Packed 2493 r2493Den 2352 16 1 := by decide +kernel
private theorem r2493G148 : Budget r2493Packed 2493 r2493Den 2368 16 3 := by decide +kernel
private theorem r2493G149 : Budget r2493Packed 2493 r2493Den 2384 16 155 := by decide +kernel
private theorem r2493G150 : Budget r2493Packed 2493 r2493Den 2400 16 75 := by decide +kernel
private theorem r2493G151 : Budget r2493Packed 2493 r2493Den 2416 16 71 := by decide +kernel
private theorem r2493G152 : Budget r2493Packed 2493 r2493Den 2432 16 65 := by decide +kernel
private theorem r2493G153 : Budget r2493Packed 2493 r2493Den 2448 16 67 := by decide +kernel
private theorem r2493G154 : Budget r2493Packed 2493 r2493Den 2464 16 53 := by decide +kernel
private theorem r2493G155 : Budget r2493Packed 2493 r2493Den 2480 16 59 := by decide +kernel
private theorem r2493G156 : Budget r2493Packed 2493 r2493Den 2496 16 64 := by decide +kernel
private theorem r2493G157 : Budget r2493Packed 2493 r2493Den 2512 16 59 := by decide +kernel
private theorem r2493G158 : Budget r2493Packed 2493 r2493Den 2528 16 47 := by decide +kernel
private theorem r2493G159 : Budget r2493Packed 2493 r2493Den 2544 16 189 := by decide +kernel
private theorem r2493G160 : Budget r2493Packed 2493 r2493Den 2560 16 143 := by decide +kernel
private theorem r2493G161 : Budget r2493Packed 2493 r2493Den 2576 16 139 := by decide +kernel
private theorem r2493G162 : Budget r2493Packed 2493 r2493Den 2592 16 143 := by decide +kernel
private theorem r2493G163 : Budget r2493Packed 2493 r2493Den 2608 16 311 := by decide +kernel
private theorem r2493G164 : Budget r2493Packed 2493 r2493Den 2624 16 533 := by decide +kernel
private theorem r2493G165 : Budget r2493Packed 2493 r2493Den 2640 16 423 := by decide +kernel
private theorem r2493G166 : Budget r2493Packed 2493 r2493Den 2656 16 591 := by decide +kernel
private theorem r2493G167 : Budget r2493Packed 2493 r2493Den 2672 16 224 := by decide +kernel
private theorem r2493G168 : Budget r2493Packed 2493 r2493Den 2688 16 15 := by decide +kernel
private theorem r2493G169 : Budget r2493Packed 2493 r2493Den 2704 4 0 := by decide +kernel
private theorem r2493S2304N32 : Budget r2493Packed 2493 r2493Den 2304 32 2 := @join r2493Packed 2493 r2493Den 2304 16 16 1 1 r2493G144 r2493G145
private theorem r2493S2336N32 : Budget r2493Packed 2493 r2493Den 2336 32 2 := @join r2493Packed 2493 r2493Den 2336 16 16 1 1 r2493G146 r2493G147
private theorem r2493S2368N32 : Budget r2493Packed 2493 r2493Den 2368 32 158 := @join r2493Packed 2493 r2493Den 2368 16 16 3 155 r2493G148 r2493G149
private theorem r2493S2400N32 : Budget r2493Packed 2493 r2493Den 2400 32 146 := @join r2493Packed 2493 r2493Den 2400 16 16 75 71 r2493G150 r2493G151
private theorem r2493S2432N32 : Budget r2493Packed 2493 r2493Den 2432 32 132 := @join r2493Packed 2493 r2493Den 2432 16 16 65 67 r2493G152 r2493G153
private theorem r2493S2464N32 : Budget r2493Packed 2493 r2493Den 2464 32 112 := @join r2493Packed 2493 r2493Den 2464 16 16 53 59 r2493G154 r2493G155
private theorem r2493S2496N32 : Budget r2493Packed 2493 r2493Den 2496 32 123 := @join r2493Packed 2493 r2493Den 2496 16 16 64 59 r2493G156 r2493G157
private theorem r2493S2528N32 : Budget r2493Packed 2493 r2493Den 2528 32 236 := @join r2493Packed 2493 r2493Den 2528 16 16 47 189 r2493G158 r2493G159
private theorem r2493S2560N32 : Budget r2493Packed 2493 r2493Den 2560 32 282 := @join r2493Packed 2493 r2493Den 2560 16 16 143 139 r2493G160 r2493G161
private theorem r2493S2592N32 : Budget r2493Packed 2493 r2493Den 2592 32 454 := @join r2493Packed 2493 r2493Den 2592 16 16 143 311 r2493G162 r2493G163
private theorem r2493S2624N32 : Budget r2493Packed 2493 r2493Den 2624 32 956 := @join r2493Packed 2493 r2493Den 2624 16 16 533 423 r2493G164 r2493G165
private theorem r2493S2656N32 : Budget r2493Packed 2493 r2493Den 2656 32 815 := @join r2493Packed 2493 r2493Den 2656 16 16 591 224 r2493G166 r2493G167
private theorem r2493S2688N20 : Budget r2493Packed 2493 r2493Den 2688 20 15 := @join r2493Packed 2493 r2493Den 2688 16 4 15 0 r2493G168 r2493G169
private theorem r2493S2304N64 : Budget r2493Packed 2493 r2493Den 2304 64 4 := @join r2493Packed 2493 r2493Den 2304 32 32 2 2 r2493S2304N32 r2493S2336N32
private theorem r2493S2368N64 : Budget r2493Packed 2493 r2493Den 2368 64 304 := @join r2493Packed 2493 r2493Den 2368 32 32 158 146 r2493S2368N32 r2493S2400N32
private theorem r2493S2432N64 : Budget r2493Packed 2493 r2493Den 2432 64 244 := @join r2493Packed 2493 r2493Den 2432 32 32 132 112 r2493S2432N32 r2493S2464N32
private theorem r2493S2496N64 : Budget r2493Packed 2493 r2493Den 2496 64 359 := @join r2493Packed 2493 r2493Den 2496 32 32 123 236 r2493S2496N32 r2493S2528N32
private theorem r2493S2560N64 : Budget r2493Packed 2493 r2493Den 2560 64 736 := @join r2493Packed 2493 r2493Den 2560 32 32 282 454 r2493S2560N32 r2493S2592N32
private theorem r2493S2624N64 : Budget r2493Packed 2493 r2493Den 2624 64 1771 := @join r2493Packed 2493 r2493Den 2624 32 32 956 815 r2493S2624N32 r2493S2656N32
private theorem r2493S2304N128 : Budget r2493Packed 2493 r2493Den 2304 128 308 := @join r2493Packed 2493 r2493Den 2304 64 64 4 304 r2493S2304N64 r2493S2368N64
private theorem r2493S2432N128 : Budget r2493Packed 2493 r2493Den 2432 128 603 := @join r2493Packed 2493 r2493Den 2432 64 64 244 359 r2493S2432N64 r2493S2496N64
private theorem r2493S2560N128 : Budget r2493Packed 2493 r2493Den 2560 128 2507 := @join r2493Packed 2493 r2493Den 2560 64 64 736 1771 r2493S2560N64 r2493S2624N64
private theorem r2493S2304N256 : Budget r2493Packed 2493 r2493Den 2304 256 911 := @join r2493Packed 2493 r2493Den 2304 128 128 308 603 r2493S2304N128 r2493S2432N128
private theorem r2493S2560N148 : Budget r2493Packed 2493 r2493Den 2560 148 2522 := @join r2493Packed 2493 r2493Den 2560 128 20 2507 15 r2493S2560N128 r2493S2688N20
private theorem r2493S2304N404 : Budget r2493Packed 2493 r2493Den 2304 404 3433 := @join r2493Packed 2493 r2493Den 2304 256 148 911 2522 r2493S2304N256 r2493S2560N148
theorem r2493Part3 : Budget r2493Packed 2493 r2493Den 2304 404 3433 := r2493S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
