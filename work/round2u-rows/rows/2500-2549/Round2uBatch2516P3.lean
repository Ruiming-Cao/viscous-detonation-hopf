import Round2uBatch2516Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2516G144 : Budget r2516Packed 2516 r2516Den 2304 16 1 := by decide +kernel
private theorem r2516G145 : Budget r2516Packed 2516 r2516Den 2320 16 1 := by decide +kernel
private theorem r2516G146 : Budget r2516Packed 2516 r2516Den 2336 16 1 := by decide +kernel
private theorem r2516G147 : Budget r2516Packed 2516 r2516Den 2352 16 1 := by decide +kernel
private theorem r2516G148 : Budget r2516Packed 2516 r2516Den 2368 16 1 := by decide +kernel
private theorem r2516G149 : Budget r2516Packed 2516 r2516Den 2384 16 32 := by decide +kernel
private theorem r2516G150 : Budget r2516Packed 2516 r2516Den 2400 16 37 := by decide +kernel
private theorem r2516G151 : Budget r2516Packed 2516 r2516Den 2416 16 25 := by decide +kernel
private theorem r2516G152 : Budget r2516Packed 2516 r2516Den 2432 16 26 := by decide +kernel
private theorem r2516G153 : Budget r2516Packed 2516 r2516Den 2448 16 12 := by decide +kernel
private theorem r2516G154 : Budget r2516Packed 2516 r2516Den 2464 16 11 := by decide +kernel
private theorem r2516G155 : Budget r2516Packed 2516 r2516Den 2480 16 19 := by decide +kernel
private theorem r2516G156 : Budget r2516Packed 2516 r2516Den 2496 16 21 := by decide +kernel
private theorem r2516G157 : Budget r2516Packed 2516 r2516Den 2512 16 27 := by decide +kernel
private theorem r2516G158 : Budget r2516Packed 2516 r2516Den 2528 16 15 := by decide +kernel
private theorem r2516G159 : Budget r2516Packed 2516 r2516Den 2544 16 39 := by decide +kernel
private theorem r2516G160 : Budget r2516Packed 2516 r2516Den 2560 16 64 := by decide +kernel
private theorem r2516G161 : Budget r2516Packed 2516 r2516Den 2576 16 34 := by decide +kernel
private theorem r2516G162 : Budget r2516Packed 2516 r2516Den 2592 16 67 := by decide +kernel
private theorem r2516G163 : Budget r2516Packed 2516 r2516Den 2608 16 40 := by decide +kernel
private theorem r2516G164 : Budget r2516Packed 2516 r2516Den 2624 16 91 := by decide +kernel
private theorem r2516G165 : Budget r2516Packed 2516 r2516Den 2640 16 100 := by decide +kernel
private theorem r2516G166 : Budget r2516Packed 2516 r2516Den 2656 16 174 := by decide +kernel
private theorem r2516G167 : Budget r2516Packed 2516 r2516Den 2672 16 167 := by decide +kernel
private theorem r2516G168 : Budget r2516Packed 2516 r2516Den 2688 16 4 := by decide +kernel
private theorem r2516G169 : Budget r2516Packed 2516 r2516Den 2704 4 0 := by decide +kernel
private theorem r2516S2304N32 : Budget r2516Packed 2516 r2516Den 2304 32 2 := @join r2516Packed 2516 r2516Den 2304 16 16 1 1 r2516G144 r2516G145
private theorem r2516S2336N32 : Budget r2516Packed 2516 r2516Den 2336 32 2 := @join r2516Packed 2516 r2516Den 2336 16 16 1 1 r2516G146 r2516G147
private theorem r2516S2368N32 : Budget r2516Packed 2516 r2516Den 2368 32 33 := @join r2516Packed 2516 r2516Den 2368 16 16 1 32 r2516G148 r2516G149
private theorem r2516S2400N32 : Budget r2516Packed 2516 r2516Den 2400 32 62 := @join r2516Packed 2516 r2516Den 2400 16 16 37 25 r2516G150 r2516G151
private theorem r2516S2432N32 : Budget r2516Packed 2516 r2516Den 2432 32 38 := @join r2516Packed 2516 r2516Den 2432 16 16 26 12 r2516G152 r2516G153
private theorem r2516S2464N32 : Budget r2516Packed 2516 r2516Den 2464 32 30 := @join r2516Packed 2516 r2516Den 2464 16 16 11 19 r2516G154 r2516G155
private theorem r2516S2496N32 : Budget r2516Packed 2516 r2516Den 2496 32 48 := @join r2516Packed 2516 r2516Den 2496 16 16 21 27 r2516G156 r2516G157
private theorem r2516S2528N32 : Budget r2516Packed 2516 r2516Den 2528 32 54 := @join r2516Packed 2516 r2516Den 2528 16 16 15 39 r2516G158 r2516G159
private theorem r2516S2560N32 : Budget r2516Packed 2516 r2516Den 2560 32 98 := @join r2516Packed 2516 r2516Den 2560 16 16 64 34 r2516G160 r2516G161
private theorem r2516S2592N32 : Budget r2516Packed 2516 r2516Den 2592 32 107 := @join r2516Packed 2516 r2516Den 2592 16 16 67 40 r2516G162 r2516G163
private theorem r2516S2624N32 : Budget r2516Packed 2516 r2516Den 2624 32 191 := @join r2516Packed 2516 r2516Den 2624 16 16 91 100 r2516G164 r2516G165
private theorem r2516S2656N32 : Budget r2516Packed 2516 r2516Den 2656 32 341 := @join r2516Packed 2516 r2516Den 2656 16 16 174 167 r2516G166 r2516G167
private theorem r2516S2688N20 : Budget r2516Packed 2516 r2516Den 2688 20 4 := @join r2516Packed 2516 r2516Den 2688 16 4 4 0 r2516G168 r2516G169
private theorem r2516S2304N64 : Budget r2516Packed 2516 r2516Den 2304 64 4 := @join r2516Packed 2516 r2516Den 2304 32 32 2 2 r2516S2304N32 r2516S2336N32
private theorem r2516S2368N64 : Budget r2516Packed 2516 r2516Den 2368 64 95 := @join r2516Packed 2516 r2516Den 2368 32 32 33 62 r2516S2368N32 r2516S2400N32
private theorem r2516S2432N64 : Budget r2516Packed 2516 r2516Den 2432 64 68 := @join r2516Packed 2516 r2516Den 2432 32 32 38 30 r2516S2432N32 r2516S2464N32
private theorem r2516S2496N64 : Budget r2516Packed 2516 r2516Den 2496 64 102 := @join r2516Packed 2516 r2516Den 2496 32 32 48 54 r2516S2496N32 r2516S2528N32
private theorem r2516S2560N64 : Budget r2516Packed 2516 r2516Den 2560 64 205 := @join r2516Packed 2516 r2516Den 2560 32 32 98 107 r2516S2560N32 r2516S2592N32
private theorem r2516S2624N64 : Budget r2516Packed 2516 r2516Den 2624 64 532 := @join r2516Packed 2516 r2516Den 2624 32 32 191 341 r2516S2624N32 r2516S2656N32
private theorem r2516S2304N128 : Budget r2516Packed 2516 r2516Den 2304 128 99 := @join r2516Packed 2516 r2516Den 2304 64 64 4 95 r2516S2304N64 r2516S2368N64
private theorem r2516S2432N128 : Budget r2516Packed 2516 r2516Den 2432 128 170 := @join r2516Packed 2516 r2516Den 2432 64 64 68 102 r2516S2432N64 r2516S2496N64
private theorem r2516S2560N128 : Budget r2516Packed 2516 r2516Den 2560 128 737 := @join r2516Packed 2516 r2516Den 2560 64 64 205 532 r2516S2560N64 r2516S2624N64
private theorem r2516S2304N256 : Budget r2516Packed 2516 r2516Den 2304 256 269 := @join r2516Packed 2516 r2516Den 2304 128 128 99 170 r2516S2304N128 r2516S2432N128
private theorem r2516S2560N148 : Budget r2516Packed 2516 r2516Den 2560 148 741 := @join r2516Packed 2516 r2516Den 2560 128 20 737 4 r2516S2560N128 r2516S2688N20
private theorem r2516S2304N404 : Budget r2516Packed 2516 r2516Den 2304 404 1010 := @join r2516Packed 2516 r2516Den 2304 256 148 269 741 r2516S2304N256 r2516S2560N148
theorem r2516Part3 : Budget r2516Packed 2516 r2516Den 2304 404 1010 := r2516S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
