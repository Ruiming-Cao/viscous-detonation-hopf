import Round2uBatch2518Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2518G144 : Budget r2518Packed 2518 r2518Den 2304 16 1 := by decide +kernel
private theorem r2518G145 : Budget r2518Packed 2518 r2518Den 2320 16 1 := by decide +kernel
private theorem r2518G146 : Budget r2518Packed 2518 r2518Den 2336 16 1 := by decide +kernel
private theorem r2518G147 : Budget r2518Packed 2518 r2518Den 2352 16 1 := by decide +kernel
private theorem r2518G148 : Budget r2518Packed 2518 r2518Den 2368 16 11 := by decide +kernel
private theorem r2518G149 : Budget r2518Packed 2518 r2518Den 2384 16 248 := by decide +kernel
private theorem r2518G150 : Budget r2518Packed 2518 r2518Den 2400 16 137 := by decide +kernel
private theorem r2518G151 : Budget r2518Packed 2518 r2518Den 2416 16 155 := by decide +kernel
private theorem r2518G152 : Budget r2518Packed 2518 r2518Den 2432 16 143 := by decide +kernel
private theorem r2518G153 : Budget r2518Packed 2518 r2518Den 2448 16 162 := by decide +kernel
private theorem r2518G154 : Budget r2518Packed 2518 r2518Den 2464 16 118 := by decide +kernel
private theorem r2518G155 : Budget r2518Packed 2518 r2518Den 2480 16 63 := by decide +kernel
private theorem r2518G156 : Budget r2518Packed 2518 r2518Den 2496 16 120 := by decide +kernel
private theorem r2518G157 : Budget r2518Packed 2518 r2518Den 2512 16 77 := by decide +kernel
private theorem r2518G158 : Budget r2518Packed 2518 r2518Den 2528 16 145 := by decide +kernel
private theorem r2518G159 : Budget r2518Packed 2518 r2518Den 2544 16 209 := by decide +kernel
private theorem r2518G160 : Budget r2518Packed 2518 r2518Den 2560 16 330 := by decide +kernel
private theorem r2518G161 : Budget r2518Packed 2518 r2518Den 2576 16 269 := by decide +kernel
private theorem r2518G162 : Budget r2518Packed 2518 r2518Den 2592 16 224 := by decide +kernel
private theorem r2518G163 : Budget r2518Packed 2518 r2518Den 2608 16 248 := by decide +kernel
private theorem r2518G164 : Budget r2518Packed 2518 r2518Den 2624 16 1074 := by decide +kernel
private theorem r2518G165 : Budget r2518Packed 2518 r2518Den 2640 16 591 := by decide +kernel
private theorem r2518G166 : Budget r2518Packed 2518 r2518Den 2656 16 1091 := by decide +kernel
private theorem r2518G167 : Budget r2518Packed 2518 r2518Den 2672 16 812 := by decide +kernel
private theorem r2518G168 : Budget r2518Packed 2518 r2518Den 2688 16 21 := by decide +kernel
private theorem r2518G169 : Budget r2518Packed 2518 r2518Den 2704 4 0 := by decide +kernel
private theorem r2518S2304N32 : Budget r2518Packed 2518 r2518Den 2304 32 2 := @join r2518Packed 2518 r2518Den 2304 16 16 1 1 r2518G144 r2518G145
private theorem r2518S2336N32 : Budget r2518Packed 2518 r2518Den 2336 32 2 := @join r2518Packed 2518 r2518Den 2336 16 16 1 1 r2518G146 r2518G147
private theorem r2518S2368N32 : Budget r2518Packed 2518 r2518Den 2368 32 259 := @join r2518Packed 2518 r2518Den 2368 16 16 11 248 r2518G148 r2518G149
private theorem r2518S2400N32 : Budget r2518Packed 2518 r2518Den 2400 32 292 := @join r2518Packed 2518 r2518Den 2400 16 16 137 155 r2518G150 r2518G151
private theorem r2518S2432N32 : Budget r2518Packed 2518 r2518Den 2432 32 305 := @join r2518Packed 2518 r2518Den 2432 16 16 143 162 r2518G152 r2518G153
private theorem r2518S2464N32 : Budget r2518Packed 2518 r2518Den 2464 32 181 := @join r2518Packed 2518 r2518Den 2464 16 16 118 63 r2518G154 r2518G155
private theorem r2518S2496N32 : Budget r2518Packed 2518 r2518Den 2496 32 197 := @join r2518Packed 2518 r2518Den 2496 16 16 120 77 r2518G156 r2518G157
private theorem r2518S2528N32 : Budget r2518Packed 2518 r2518Den 2528 32 354 := @join r2518Packed 2518 r2518Den 2528 16 16 145 209 r2518G158 r2518G159
private theorem r2518S2560N32 : Budget r2518Packed 2518 r2518Den 2560 32 599 := @join r2518Packed 2518 r2518Den 2560 16 16 330 269 r2518G160 r2518G161
private theorem r2518S2592N32 : Budget r2518Packed 2518 r2518Den 2592 32 472 := @join r2518Packed 2518 r2518Den 2592 16 16 224 248 r2518G162 r2518G163
private theorem r2518S2624N32 : Budget r2518Packed 2518 r2518Den 2624 32 1665 := @join r2518Packed 2518 r2518Den 2624 16 16 1074 591 r2518G164 r2518G165
private theorem r2518S2656N32 : Budget r2518Packed 2518 r2518Den 2656 32 1903 := @join r2518Packed 2518 r2518Den 2656 16 16 1091 812 r2518G166 r2518G167
private theorem r2518S2688N20 : Budget r2518Packed 2518 r2518Den 2688 20 21 := @join r2518Packed 2518 r2518Den 2688 16 4 21 0 r2518G168 r2518G169
private theorem r2518S2304N64 : Budget r2518Packed 2518 r2518Den 2304 64 4 := @join r2518Packed 2518 r2518Den 2304 32 32 2 2 r2518S2304N32 r2518S2336N32
private theorem r2518S2368N64 : Budget r2518Packed 2518 r2518Den 2368 64 551 := @join r2518Packed 2518 r2518Den 2368 32 32 259 292 r2518S2368N32 r2518S2400N32
private theorem r2518S2432N64 : Budget r2518Packed 2518 r2518Den 2432 64 486 := @join r2518Packed 2518 r2518Den 2432 32 32 305 181 r2518S2432N32 r2518S2464N32
private theorem r2518S2496N64 : Budget r2518Packed 2518 r2518Den 2496 64 551 := @join r2518Packed 2518 r2518Den 2496 32 32 197 354 r2518S2496N32 r2518S2528N32
private theorem r2518S2560N64 : Budget r2518Packed 2518 r2518Den 2560 64 1071 := @join r2518Packed 2518 r2518Den 2560 32 32 599 472 r2518S2560N32 r2518S2592N32
private theorem r2518S2624N64 : Budget r2518Packed 2518 r2518Den 2624 64 3568 := @join r2518Packed 2518 r2518Den 2624 32 32 1665 1903 r2518S2624N32 r2518S2656N32
private theorem r2518S2304N128 : Budget r2518Packed 2518 r2518Den 2304 128 555 := @join r2518Packed 2518 r2518Den 2304 64 64 4 551 r2518S2304N64 r2518S2368N64
private theorem r2518S2432N128 : Budget r2518Packed 2518 r2518Den 2432 128 1037 := @join r2518Packed 2518 r2518Den 2432 64 64 486 551 r2518S2432N64 r2518S2496N64
private theorem r2518S2560N128 : Budget r2518Packed 2518 r2518Den 2560 128 4639 := @join r2518Packed 2518 r2518Den 2560 64 64 1071 3568 r2518S2560N64 r2518S2624N64
private theorem r2518S2304N256 : Budget r2518Packed 2518 r2518Den 2304 256 1592 := @join r2518Packed 2518 r2518Den 2304 128 128 555 1037 r2518S2304N128 r2518S2432N128
private theorem r2518S2560N148 : Budget r2518Packed 2518 r2518Den 2560 148 4660 := @join r2518Packed 2518 r2518Den 2560 128 20 4639 21 r2518S2560N128 r2518S2688N20
private theorem r2518S2304N404 : Budget r2518Packed 2518 r2518Den 2304 404 6252 := @join r2518Packed 2518 r2518Den 2304 256 148 1592 4660 r2518S2304N256 r2518S2560N148
theorem r2518Part3 : Budget r2518Packed 2518 r2518Den 2304 404 6252 := r2518S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
