import Round2uBatch2660Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2660G144 : Budget r2660Packed 2660 r2660Den 2304 16 1 := by decide +kernel
private theorem r2660G145 : Budget r2660Packed 2660 r2660Den 2320 16 1 := by decide +kernel
private theorem r2660G146 : Budget r2660Packed 2660 r2660Den 2336 16 1 := by decide +kernel
private theorem r2660G147 : Budget r2660Packed 2660 r2660Den 2352 16 1 := by decide +kernel
private theorem r2660G148 : Budget r2660Packed 2660 r2660Den 2368 16 1 := by decide +kernel
private theorem r2660G149 : Budget r2660Packed 2660 r2660Den 2384 16 8 := by decide +kernel
private theorem r2660G150 : Budget r2660Packed 2660 r2660Den 2400 16 10 := by decide +kernel
private theorem r2660G151 : Budget r2660Packed 2660 r2660Den 2416 16 7 := by decide +kernel
private theorem r2660G152 : Budget r2660Packed 2660 r2660Den 2432 16 7 := by decide +kernel
private theorem r2660G153 : Budget r2660Packed 2660 r2660Den 2448 16 7 := by decide +kernel
private theorem r2660G154 : Budget r2660Packed 2660 r2660Den 2464 16 3 := by decide +kernel
private theorem r2660G155 : Budget r2660Packed 2660 r2660Den 2480 16 4 := by decide +kernel
private theorem r2660G156 : Budget r2660Packed 2660 r2660Den 2496 16 6 := by decide +kernel
private theorem r2660G157 : Budget r2660Packed 2660 r2660Den 2512 16 12 := by decide +kernel
private theorem r2660G158 : Budget r2660Packed 2660 r2660Den 2528 16 6 := by decide +kernel
private theorem r2660G159 : Budget r2660Packed 2660 r2660Den 2544 16 14 := by decide +kernel
private theorem r2660G160 : Budget r2660Packed 2660 r2660Den 2560 16 13 := by decide +kernel
private theorem r2660G161 : Budget r2660Packed 2660 r2660Den 2576 16 19 := by decide +kernel
private theorem r2660G162 : Budget r2660Packed 2660 r2660Den 2592 16 21 := by decide +kernel
private theorem r2660G163 : Budget r2660Packed 2660 r2660Den 2608 16 27 := by decide +kernel
private theorem r2660G164 : Budget r2660Packed 2660 r2660Den 2624 16 26 := by decide +kernel
private theorem r2660G165 : Budget r2660Packed 2660 r2660Den 2640 16 51 := by decide +kernel
private theorem r2660G166 : Budget r2660Packed 2660 r2660Den 2656 16 46 := by decide +kernel
private theorem r2660G167 : Budget r2660Packed 2660 r2660Den 2672 16 51 := by decide +kernel
private theorem r2660G168 : Budget r2660Packed 2660 r2660Den 2688 16 1 := by decide +kernel
private theorem r2660G169 : Budget r2660Packed 2660 r2660Den 2704 4 0 := by decide +kernel
private theorem r2660S2304N32 : Budget r2660Packed 2660 r2660Den 2304 32 2 := @join r2660Packed 2660 r2660Den 2304 16 16 1 1 r2660G144 r2660G145
private theorem r2660S2336N32 : Budget r2660Packed 2660 r2660Den 2336 32 2 := @join r2660Packed 2660 r2660Den 2336 16 16 1 1 r2660G146 r2660G147
private theorem r2660S2368N32 : Budget r2660Packed 2660 r2660Den 2368 32 9 := @join r2660Packed 2660 r2660Den 2368 16 16 1 8 r2660G148 r2660G149
private theorem r2660S2400N32 : Budget r2660Packed 2660 r2660Den 2400 32 17 := @join r2660Packed 2660 r2660Den 2400 16 16 10 7 r2660G150 r2660G151
private theorem r2660S2432N32 : Budget r2660Packed 2660 r2660Den 2432 32 14 := @join r2660Packed 2660 r2660Den 2432 16 16 7 7 r2660G152 r2660G153
private theorem r2660S2464N32 : Budget r2660Packed 2660 r2660Den 2464 32 7 := @join r2660Packed 2660 r2660Den 2464 16 16 3 4 r2660G154 r2660G155
private theorem r2660S2496N32 : Budget r2660Packed 2660 r2660Den 2496 32 18 := @join r2660Packed 2660 r2660Den 2496 16 16 6 12 r2660G156 r2660G157
private theorem r2660S2528N32 : Budget r2660Packed 2660 r2660Den 2528 32 20 := @join r2660Packed 2660 r2660Den 2528 16 16 6 14 r2660G158 r2660G159
private theorem r2660S2560N32 : Budget r2660Packed 2660 r2660Den 2560 32 32 := @join r2660Packed 2660 r2660Den 2560 16 16 13 19 r2660G160 r2660G161
private theorem r2660S2592N32 : Budget r2660Packed 2660 r2660Den 2592 32 48 := @join r2660Packed 2660 r2660Den 2592 16 16 21 27 r2660G162 r2660G163
private theorem r2660S2624N32 : Budget r2660Packed 2660 r2660Den 2624 32 77 := @join r2660Packed 2660 r2660Den 2624 16 16 26 51 r2660G164 r2660G165
private theorem r2660S2656N32 : Budget r2660Packed 2660 r2660Den 2656 32 97 := @join r2660Packed 2660 r2660Den 2656 16 16 46 51 r2660G166 r2660G167
private theorem r2660S2688N20 : Budget r2660Packed 2660 r2660Den 2688 20 1 := @join r2660Packed 2660 r2660Den 2688 16 4 1 0 r2660G168 r2660G169
private theorem r2660S2304N64 : Budget r2660Packed 2660 r2660Den 2304 64 4 := @join r2660Packed 2660 r2660Den 2304 32 32 2 2 r2660S2304N32 r2660S2336N32
private theorem r2660S2368N64 : Budget r2660Packed 2660 r2660Den 2368 64 26 := @join r2660Packed 2660 r2660Den 2368 32 32 9 17 r2660S2368N32 r2660S2400N32
private theorem r2660S2432N64 : Budget r2660Packed 2660 r2660Den 2432 64 21 := @join r2660Packed 2660 r2660Den 2432 32 32 14 7 r2660S2432N32 r2660S2464N32
private theorem r2660S2496N64 : Budget r2660Packed 2660 r2660Den 2496 64 38 := @join r2660Packed 2660 r2660Den 2496 32 32 18 20 r2660S2496N32 r2660S2528N32
private theorem r2660S2560N64 : Budget r2660Packed 2660 r2660Den 2560 64 80 := @join r2660Packed 2660 r2660Den 2560 32 32 32 48 r2660S2560N32 r2660S2592N32
private theorem r2660S2624N64 : Budget r2660Packed 2660 r2660Den 2624 64 174 := @join r2660Packed 2660 r2660Den 2624 32 32 77 97 r2660S2624N32 r2660S2656N32
private theorem r2660S2304N128 : Budget r2660Packed 2660 r2660Den 2304 128 30 := @join r2660Packed 2660 r2660Den 2304 64 64 4 26 r2660S2304N64 r2660S2368N64
private theorem r2660S2432N128 : Budget r2660Packed 2660 r2660Den 2432 128 59 := @join r2660Packed 2660 r2660Den 2432 64 64 21 38 r2660S2432N64 r2660S2496N64
private theorem r2660S2560N128 : Budget r2660Packed 2660 r2660Den 2560 128 254 := @join r2660Packed 2660 r2660Den 2560 64 64 80 174 r2660S2560N64 r2660S2624N64
private theorem r2660S2304N256 : Budget r2660Packed 2660 r2660Den 2304 256 89 := @join r2660Packed 2660 r2660Den 2304 128 128 30 59 r2660S2304N128 r2660S2432N128
private theorem r2660S2560N148 : Budget r2660Packed 2660 r2660Den 2560 148 255 := @join r2660Packed 2660 r2660Den 2560 128 20 254 1 r2660S2560N128 r2660S2688N20
private theorem r2660S2304N404 : Budget r2660Packed 2660 r2660Den 2304 404 344 := @join r2660Packed 2660 r2660Den 2304 256 148 89 255 r2660S2304N256 r2660S2560N148
theorem r2660Part3 : Budget r2660Packed 2660 r2660Den 2304 404 344 := r2660S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
