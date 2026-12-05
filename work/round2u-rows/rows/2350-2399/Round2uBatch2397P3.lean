import Round2uBatch2397Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2397G144 : Budget r2397Packed 2397 r2397Den 2304 16 1 := by decide +kernel
private theorem r2397G145 : Budget r2397Packed 2397 r2397Den 2320 16 1 := by decide +kernel
private theorem r2397G146 : Budget r2397Packed 2397 r2397Den 2336 16 1 := by decide +kernel
private theorem r2397G147 : Budget r2397Packed 2397 r2397Den 2352 16 1 := by decide +kernel
private theorem r2397G148 : Budget r2397Packed 2397 r2397Den 2368 16 2 := by decide +kernel
private theorem r2397G149 : Budget r2397Packed 2397 r2397Den 2384 16 34 := by decide +kernel
private theorem r2397G150 : Budget r2397Packed 2397 r2397Den 2400 16 28 := by decide +kernel
private theorem r2397G151 : Budget r2397Packed 2397 r2397Den 2416 16 20 := by decide +kernel
private theorem r2397G152 : Budget r2397Packed 2397 r2397Den 2432 16 17 := by decide +kernel
private theorem r2397G153 : Budget r2397Packed 2397 r2397Den 2448 16 13 := by decide +kernel
private theorem r2397G154 : Budget r2397Packed 2397 r2397Den 2464 16 13 := by decide +kernel
private theorem r2397G155 : Budget r2397Packed 2397 r2397Den 2480 16 11 := by decide +kernel
private theorem r2397G156 : Budget r2397Packed 2397 r2397Den 2496 16 26 := by decide +kernel
private theorem r2397G157 : Budget r2397Packed 2397 r2397Den 2512 16 19 := by decide +kernel
private theorem r2397G158 : Budget r2397Packed 2397 r2397Den 2528 16 18 := by decide +kernel
private theorem r2397G159 : Budget r2397Packed 2397 r2397Den 2544 16 33 := by decide +kernel
private theorem r2397G160 : Budget r2397Packed 2397 r2397Den 2560 16 59 := by decide +kernel
private theorem r2397G161 : Budget r2397Packed 2397 r2397Den 2576 16 50 := by decide +kernel
private theorem r2397G162 : Budget r2397Packed 2397 r2397Den 2592 16 82 := by decide +kernel
private theorem r2397G163 : Budget r2397Packed 2397 r2397Den 2608 16 55 := by decide +kernel
private theorem r2397G164 : Budget r2397Packed 2397 r2397Den 2624 16 120 := by decide +kernel
private theorem r2397G165 : Budget r2397Packed 2397 r2397Den 2640 16 115 := by decide +kernel
private theorem r2397G166 : Budget r2397Packed 2397 r2397Den 2656 16 110 := by decide +kernel
private theorem r2397G167 : Budget r2397Packed 2397 r2397Den 2672 16 159 := by decide +kernel
private theorem r2397G168 : Budget r2397Packed 2397 r2397Den 2688 16 6 := by decide +kernel
private theorem r2397G169 : Budget r2397Packed 2397 r2397Den 2704 4 0 := by decide +kernel
private theorem r2397S2304N32 : Budget r2397Packed 2397 r2397Den 2304 32 2 := @join r2397Packed 2397 r2397Den 2304 16 16 1 1 r2397G144 r2397G145
private theorem r2397S2336N32 : Budget r2397Packed 2397 r2397Den 2336 32 2 := @join r2397Packed 2397 r2397Den 2336 16 16 1 1 r2397G146 r2397G147
private theorem r2397S2368N32 : Budget r2397Packed 2397 r2397Den 2368 32 36 := @join r2397Packed 2397 r2397Den 2368 16 16 2 34 r2397G148 r2397G149
private theorem r2397S2400N32 : Budget r2397Packed 2397 r2397Den 2400 32 48 := @join r2397Packed 2397 r2397Den 2400 16 16 28 20 r2397G150 r2397G151
private theorem r2397S2432N32 : Budget r2397Packed 2397 r2397Den 2432 32 30 := @join r2397Packed 2397 r2397Den 2432 16 16 17 13 r2397G152 r2397G153
private theorem r2397S2464N32 : Budget r2397Packed 2397 r2397Den 2464 32 24 := @join r2397Packed 2397 r2397Den 2464 16 16 13 11 r2397G154 r2397G155
private theorem r2397S2496N32 : Budget r2397Packed 2397 r2397Den 2496 32 45 := @join r2397Packed 2397 r2397Den 2496 16 16 26 19 r2397G156 r2397G157
private theorem r2397S2528N32 : Budget r2397Packed 2397 r2397Den 2528 32 51 := @join r2397Packed 2397 r2397Den 2528 16 16 18 33 r2397G158 r2397G159
private theorem r2397S2560N32 : Budget r2397Packed 2397 r2397Den 2560 32 109 := @join r2397Packed 2397 r2397Den 2560 16 16 59 50 r2397G160 r2397G161
private theorem r2397S2592N32 : Budget r2397Packed 2397 r2397Den 2592 32 137 := @join r2397Packed 2397 r2397Den 2592 16 16 82 55 r2397G162 r2397G163
private theorem r2397S2624N32 : Budget r2397Packed 2397 r2397Den 2624 32 235 := @join r2397Packed 2397 r2397Den 2624 16 16 120 115 r2397G164 r2397G165
private theorem r2397S2656N32 : Budget r2397Packed 2397 r2397Den 2656 32 269 := @join r2397Packed 2397 r2397Den 2656 16 16 110 159 r2397G166 r2397G167
private theorem r2397S2688N20 : Budget r2397Packed 2397 r2397Den 2688 20 6 := @join r2397Packed 2397 r2397Den 2688 16 4 6 0 r2397G168 r2397G169
private theorem r2397S2304N64 : Budget r2397Packed 2397 r2397Den 2304 64 4 := @join r2397Packed 2397 r2397Den 2304 32 32 2 2 r2397S2304N32 r2397S2336N32
private theorem r2397S2368N64 : Budget r2397Packed 2397 r2397Den 2368 64 84 := @join r2397Packed 2397 r2397Den 2368 32 32 36 48 r2397S2368N32 r2397S2400N32
private theorem r2397S2432N64 : Budget r2397Packed 2397 r2397Den 2432 64 54 := @join r2397Packed 2397 r2397Den 2432 32 32 30 24 r2397S2432N32 r2397S2464N32
private theorem r2397S2496N64 : Budget r2397Packed 2397 r2397Den 2496 64 96 := @join r2397Packed 2397 r2397Den 2496 32 32 45 51 r2397S2496N32 r2397S2528N32
private theorem r2397S2560N64 : Budget r2397Packed 2397 r2397Den 2560 64 246 := @join r2397Packed 2397 r2397Den 2560 32 32 109 137 r2397S2560N32 r2397S2592N32
private theorem r2397S2624N64 : Budget r2397Packed 2397 r2397Den 2624 64 504 := @join r2397Packed 2397 r2397Den 2624 32 32 235 269 r2397S2624N32 r2397S2656N32
private theorem r2397S2304N128 : Budget r2397Packed 2397 r2397Den 2304 128 88 := @join r2397Packed 2397 r2397Den 2304 64 64 4 84 r2397S2304N64 r2397S2368N64
private theorem r2397S2432N128 : Budget r2397Packed 2397 r2397Den 2432 128 150 := @join r2397Packed 2397 r2397Den 2432 64 64 54 96 r2397S2432N64 r2397S2496N64
private theorem r2397S2560N128 : Budget r2397Packed 2397 r2397Den 2560 128 750 := @join r2397Packed 2397 r2397Den 2560 64 64 246 504 r2397S2560N64 r2397S2624N64
private theorem r2397S2304N256 : Budget r2397Packed 2397 r2397Den 2304 256 238 := @join r2397Packed 2397 r2397Den 2304 128 128 88 150 r2397S2304N128 r2397S2432N128
private theorem r2397S2560N148 : Budget r2397Packed 2397 r2397Den 2560 148 756 := @join r2397Packed 2397 r2397Den 2560 128 20 750 6 r2397S2560N128 r2397S2688N20
private theorem r2397S2304N404 : Budget r2397Packed 2397 r2397Den 2304 404 994 := @join r2397Packed 2397 r2397Den 2304 256 148 238 756 r2397S2304N256 r2397S2560N148
theorem r2397Part3 : Budget r2397Packed 2397 r2397Den 2304 404 994 := r2397S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
