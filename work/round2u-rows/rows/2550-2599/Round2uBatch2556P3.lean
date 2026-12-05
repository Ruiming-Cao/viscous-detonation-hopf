import Round2uBatch2556Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2556G144 : Budget r2556Packed 2556 r2556Den 2304 16 1 := by decide +kernel
private theorem r2556G145 : Budget r2556Packed 2556 r2556Den 2320 16 1 := by decide +kernel
private theorem r2556G146 : Budget r2556Packed 2556 r2556Den 2336 16 1 := by decide +kernel
private theorem r2556G147 : Budget r2556Packed 2556 r2556Den 2352 16 1 := by decide +kernel
private theorem r2556G148 : Budget r2556Packed 2556 r2556Den 2368 16 1 := by decide +kernel
private theorem r2556G149 : Budget r2556Packed 2556 r2556Den 2384 16 35 := by decide +kernel
private theorem r2556G150 : Budget r2556Packed 2556 r2556Den 2400 16 30 := by decide +kernel
private theorem r2556G151 : Budget r2556Packed 2556 r2556Den 2416 16 20 := by decide +kernel
private theorem r2556G152 : Budget r2556Packed 2556 r2556Den 2432 16 29 := by decide +kernel
private theorem r2556G153 : Budget r2556Packed 2556 r2556Den 2448 16 17 := by decide +kernel
private theorem r2556G154 : Budget r2556Packed 2556 r2556Den 2464 16 8 := by decide +kernel
private theorem r2556G155 : Budget r2556Packed 2556 r2556Den 2480 16 11 := by decide +kernel
private theorem r2556G156 : Budget r2556Packed 2556 r2556Den 2496 16 20 := by decide +kernel
private theorem r2556G157 : Budget r2556Packed 2556 r2556Den 2512 16 22 := by decide +kernel
private theorem r2556G158 : Budget r2556Packed 2556 r2556Den 2528 16 29 := by decide +kernel
private theorem r2556G159 : Budget r2556Packed 2556 r2556Den 2544 16 19 := by decide +kernel
private theorem r2556G160 : Budget r2556Packed 2556 r2556Den 2560 16 55 := by decide +kernel
private theorem r2556G161 : Budget r2556Packed 2556 r2556Den 2576 16 38 := by decide +kernel
private theorem r2556G162 : Budget r2556Packed 2556 r2556Den 2592 16 52 := by decide +kernel
private theorem r2556G163 : Budget r2556Packed 2556 r2556Den 2608 16 55 := by decide +kernel
private theorem r2556G164 : Budget r2556Packed 2556 r2556Den 2624 16 93 := by decide +kernel
private theorem r2556G165 : Budget r2556Packed 2556 r2556Den 2640 16 67 := by decide +kernel
private theorem r2556G166 : Budget r2556Packed 2556 r2556Den 2656 16 101 := by decide +kernel
private theorem r2556G167 : Budget r2556Packed 2556 r2556Den 2672 16 61 := by decide +kernel
private theorem r2556G168 : Budget r2556Packed 2556 r2556Den 2688 16 3 := by decide +kernel
private theorem r2556G169 : Budget r2556Packed 2556 r2556Den 2704 4 0 := by decide +kernel
private theorem r2556S2304N32 : Budget r2556Packed 2556 r2556Den 2304 32 2 := @join r2556Packed 2556 r2556Den 2304 16 16 1 1 r2556G144 r2556G145
private theorem r2556S2336N32 : Budget r2556Packed 2556 r2556Den 2336 32 2 := @join r2556Packed 2556 r2556Den 2336 16 16 1 1 r2556G146 r2556G147
private theorem r2556S2368N32 : Budget r2556Packed 2556 r2556Den 2368 32 36 := @join r2556Packed 2556 r2556Den 2368 16 16 1 35 r2556G148 r2556G149
private theorem r2556S2400N32 : Budget r2556Packed 2556 r2556Den 2400 32 50 := @join r2556Packed 2556 r2556Den 2400 16 16 30 20 r2556G150 r2556G151
private theorem r2556S2432N32 : Budget r2556Packed 2556 r2556Den 2432 32 46 := @join r2556Packed 2556 r2556Den 2432 16 16 29 17 r2556G152 r2556G153
private theorem r2556S2464N32 : Budget r2556Packed 2556 r2556Den 2464 32 19 := @join r2556Packed 2556 r2556Den 2464 16 16 8 11 r2556G154 r2556G155
private theorem r2556S2496N32 : Budget r2556Packed 2556 r2556Den 2496 32 42 := @join r2556Packed 2556 r2556Den 2496 16 16 20 22 r2556G156 r2556G157
private theorem r2556S2528N32 : Budget r2556Packed 2556 r2556Den 2528 32 48 := @join r2556Packed 2556 r2556Den 2528 16 16 29 19 r2556G158 r2556G159
private theorem r2556S2560N32 : Budget r2556Packed 2556 r2556Den 2560 32 93 := @join r2556Packed 2556 r2556Den 2560 16 16 55 38 r2556G160 r2556G161
private theorem r2556S2592N32 : Budget r2556Packed 2556 r2556Den 2592 32 107 := @join r2556Packed 2556 r2556Den 2592 16 16 52 55 r2556G162 r2556G163
private theorem r2556S2624N32 : Budget r2556Packed 2556 r2556Den 2624 32 160 := @join r2556Packed 2556 r2556Den 2624 16 16 93 67 r2556G164 r2556G165
private theorem r2556S2656N32 : Budget r2556Packed 2556 r2556Den 2656 32 162 := @join r2556Packed 2556 r2556Den 2656 16 16 101 61 r2556G166 r2556G167
private theorem r2556S2688N20 : Budget r2556Packed 2556 r2556Den 2688 20 3 := @join r2556Packed 2556 r2556Den 2688 16 4 3 0 r2556G168 r2556G169
private theorem r2556S2304N64 : Budget r2556Packed 2556 r2556Den 2304 64 4 := @join r2556Packed 2556 r2556Den 2304 32 32 2 2 r2556S2304N32 r2556S2336N32
private theorem r2556S2368N64 : Budget r2556Packed 2556 r2556Den 2368 64 86 := @join r2556Packed 2556 r2556Den 2368 32 32 36 50 r2556S2368N32 r2556S2400N32
private theorem r2556S2432N64 : Budget r2556Packed 2556 r2556Den 2432 64 65 := @join r2556Packed 2556 r2556Den 2432 32 32 46 19 r2556S2432N32 r2556S2464N32
private theorem r2556S2496N64 : Budget r2556Packed 2556 r2556Den 2496 64 90 := @join r2556Packed 2556 r2556Den 2496 32 32 42 48 r2556S2496N32 r2556S2528N32
private theorem r2556S2560N64 : Budget r2556Packed 2556 r2556Den 2560 64 200 := @join r2556Packed 2556 r2556Den 2560 32 32 93 107 r2556S2560N32 r2556S2592N32
private theorem r2556S2624N64 : Budget r2556Packed 2556 r2556Den 2624 64 322 := @join r2556Packed 2556 r2556Den 2624 32 32 160 162 r2556S2624N32 r2556S2656N32
private theorem r2556S2304N128 : Budget r2556Packed 2556 r2556Den 2304 128 90 := @join r2556Packed 2556 r2556Den 2304 64 64 4 86 r2556S2304N64 r2556S2368N64
private theorem r2556S2432N128 : Budget r2556Packed 2556 r2556Den 2432 128 155 := @join r2556Packed 2556 r2556Den 2432 64 64 65 90 r2556S2432N64 r2556S2496N64
private theorem r2556S2560N128 : Budget r2556Packed 2556 r2556Den 2560 128 522 := @join r2556Packed 2556 r2556Den 2560 64 64 200 322 r2556S2560N64 r2556S2624N64
private theorem r2556S2304N256 : Budget r2556Packed 2556 r2556Den 2304 256 245 := @join r2556Packed 2556 r2556Den 2304 128 128 90 155 r2556S2304N128 r2556S2432N128
private theorem r2556S2560N148 : Budget r2556Packed 2556 r2556Den 2560 148 525 := @join r2556Packed 2556 r2556Den 2560 128 20 522 3 r2556S2560N128 r2556S2688N20
private theorem r2556S2304N404 : Budget r2556Packed 2556 r2556Den 2304 404 770 := @join r2556Packed 2556 r2556Den 2304 256 148 245 525 r2556S2304N256 r2556S2560N148
theorem r2556Part3 : Budget r2556Packed 2556 r2556Den 2304 404 770 := r2556S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
