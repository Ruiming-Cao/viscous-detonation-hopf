import Round2uBatch2610Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2610G144 : Budget r2610Packed 2610 r2610Den 2304 16 1 := by decide +kernel
private theorem r2610G145 : Budget r2610Packed 2610 r2610Den 2320 16 1 := by decide +kernel
private theorem r2610G146 : Budget r2610Packed 2610 r2610Den 2336 16 1 := by decide +kernel
private theorem r2610G147 : Budget r2610Packed 2610 r2610Den 2352 16 1 := by decide +kernel
private theorem r2610G148 : Budget r2610Packed 2610 r2610Den 2368 16 2 := by decide +kernel
private theorem r2610G149 : Budget r2610Packed 2610 r2610Den 2384 16 172 := by decide +kernel
private theorem r2610G150 : Budget r2610Packed 2610 r2610Den 2400 16 127 := by decide +kernel
private theorem r2610G151 : Budget r2610Packed 2610 r2610Den 2416 16 126 := by decide +kernel
private theorem r2610G152 : Budget r2610Packed 2610 r2610Den 2432 16 45 := by decide +kernel
private theorem r2610G153 : Budget r2610Packed 2610 r2610Den 2448 16 57 := by decide +kernel
private theorem r2610G154 : Budget r2610Packed 2610 r2610Den 2464 16 51 := by decide +kernel
private theorem r2610G155 : Budget r2610Packed 2610 r2610Den 2480 16 78 := by decide +kernel
private theorem r2610G156 : Budget r2610Packed 2610 r2610Den 2496 16 66 := by decide +kernel
private theorem r2610G157 : Budget r2610Packed 2610 r2610Den 2512 16 59 := by decide +kernel
private theorem r2610G158 : Budget r2610Packed 2610 r2610Den 2528 16 61 := by decide +kernel
private theorem r2610G159 : Budget r2610Packed 2610 r2610Den 2544 16 157 := by decide +kernel
private theorem r2610G160 : Budget r2610Packed 2610 r2610Den 2560 16 190 := by decide +kernel
private theorem r2610G161 : Budget r2610Packed 2610 r2610Den 2576 16 141 := by decide +kernel
private theorem r2610G162 : Budget r2610Packed 2610 r2610Den 2592 16 184 := by decide +kernel
private theorem r2610G163 : Budget r2610Packed 2610 r2610Den 2608 16 339 := by decide +kernel
private theorem r2610G164 : Budget r2610Packed 2610 r2610Den 2624 16 161 := by decide +kernel
private theorem r2610G165 : Budget r2610Packed 2610 r2610Den 2640 16 585 := by decide +kernel
private theorem r2610G166 : Budget r2610Packed 2610 r2610Den 2656 16 447 := by decide +kernel
private theorem r2610G167 : Budget r2610Packed 2610 r2610Den 2672 16 381 := by decide +kernel
private theorem r2610G168 : Budget r2610Packed 2610 r2610Den 2688 16 16 := by decide +kernel
private theorem r2610G169 : Budget r2610Packed 2610 r2610Den 2704 4 0 := by decide +kernel
private theorem r2610S2304N32 : Budget r2610Packed 2610 r2610Den 2304 32 2 := @join r2610Packed 2610 r2610Den 2304 16 16 1 1 r2610G144 r2610G145
private theorem r2610S2336N32 : Budget r2610Packed 2610 r2610Den 2336 32 2 := @join r2610Packed 2610 r2610Den 2336 16 16 1 1 r2610G146 r2610G147
private theorem r2610S2368N32 : Budget r2610Packed 2610 r2610Den 2368 32 174 := @join r2610Packed 2610 r2610Den 2368 16 16 2 172 r2610G148 r2610G149
private theorem r2610S2400N32 : Budget r2610Packed 2610 r2610Den 2400 32 253 := @join r2610Packed 2610 r2610Den 2400 16 16 127 126 r2610G150 r2610G151
private theorem r2610S2432N32 : Budget r2610Packed 2610 r2610Den 2432 32 102 := @join r2610Packed 2610 r2610Den 2432 16 16 45 57 r2610G152 r2610G153
private theorem r2610S2464N32 : Budget r2610Packed 2610 r2610Den 2464 32 129 := @join r2610Packed 2610 r2610Den 2464 16 16 51 78 r2610G154 r2610G155
private theorem r2610S2496N32 : Budget r2610Packed 2610 r2610Den 2496 32 125 := @join r2610Packed 2610 r2610Den 2496 16 16 66 59 r2610G156 r2610G157
private theorem r2610S2528N32 : Budget r2610Packed 2610 r2610Den 2528 32 218 := @join r2610Packed 2610 r2610Den 2528 16 16 61 157 r2610G158 r2610G159
private theorem r2610S2560N32 : Budget r2610Packed 2610 r2610Den 2560 32 331 := @join r2610Packed 2610 r2610Den 2560 16 16 190 141 r2610G160 r2610G161
private theorem r2610S2592N32 : Budget r2610Packed 2610 r2610Den 2592 32 523 := @join r2610Packed 2610 r2610Den 2592 16 16 184 339 r2610G162 r2610G163
private theorem r2610S2624N32 : Budget r2610Packed 2610 r2610Den 2624 32 746 := @join r2610Packed 2610 r2610Den 2624 16 16 161 585 r2610G164 r2610G165
private theorem r2610S2656N32 : Budget r2610Packed 2610 r2610Den 2656 32 828 := @join r2610Packed 2610 r2610Den 2656 16 16 447 381 r2610G166 r2610G167
private theorem r2610S2688N20 : Budget r2610Packed 2610 r2610Den 2688 20 16 := @join r2610Packed 2610 r2610Den 2688 16 4 16 0 r2610G168 r2610G169
private theorem r2610S2304N64 : Budget r2610Packed 2610 r2610Den 2304 64 4 := @join r2610Packed 2610 r2610Den 2304 32 32 2 2 r2610S2304N32 r2610S2336N32
private theorem r2610S2368N64 : Budget r2610Packed 2610 r2610Den 2368 64 427 := @join r2610Packed 2610 r2610Den 2368 32 32 174 253 r2610S2368N32 r2610S2400N32
private theorem r2610S2432N64 : Budget r2610Packed 2610 r2610Den 2432 64 231 := @join r2610Packed 2610 r2610Den 2432 32 32 102 129 r2610S2432N32 r2610S2464N32
private theorem r2610S2496N64 : Budget r2610Packed 2610 r2610Den 2496 64 343 := @join r2610Packed 2610 r2610Den 2496 32 32 125 218 r2610S2496N32 r2610S2528N32
private theorem r2610S2560N64 : Budget r2610Packed 2610 r2610Den 2560 64 854 := @join r2610Packed 2610 r2610Den 2560 32 32 331 523 r2610S2560N32 r2610S2592N32
private theorem r2610S2624N64 : Budget r2610Packed 2610 r2610Den 2624 64 1574 := @join r2610Packed 2610 r2610Den 2624 32 32 746 828 r2610S2624N32 r2610S2656N32
private theorem r2610S2304N128 : Budget r2610Packed 2610 r2610Den 2304 128 431 := @join r2610Packed 2610 r2610Den 2304 64 64 4 427 r2610S2304N64 r2610S2368N64
private theorem r2610S2432N128 : Budget r2610Packed 2610 r2610Den 2432 128 574 := @join r2610Packed 2610 r2610Den 2432 64 64 231 343 r2610S2432N64 r2610S2496N64
private theorem r2610S2560N128 : Budget r2610Packed 2610 r2610Den 2560 128 2428 := @join r2610Packed 2610 r2610Den 2560 64 64 854 1574 r2610S2560N64 r2610S2624N64
private theorem r2610S2304N256 : Budget r2610Packed 2610 r2610Den 2304 256 1005 := @join r2610Packed 2610 r2610Den 2304 128 128 431 574 r2610S2304N128 r2610S2432N128
private theorem r2610S2560N148 : Budget r2610Packed 2610 r2610Den 2560 148 2444 := @join r2610Packed 2610 r2610Den 2560 128 20 2428 16 r2610S2560N128 r2610S2688N20
private theorem r2610S2304N404 : Budget r2610Packed 2610 r2610Den 2304 404 3449 := @join r2610Packed 2610 r2610Den 2304 256 148 1005 2444 r2610S2304N256 r2610S2560N148
theorem r2610Part3 : Budget r2610Packed 2610 r2610Den 2304 404 3449 := r2610S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
