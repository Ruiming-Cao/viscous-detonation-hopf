import Round2uBatch2685Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2685G144 : Budget r2685Packed 2685 r2685Den 2304 16 1 := by decide +kernel
private theorem r2685G145 : Budget r2685Packed 2685 r2685Den 2320 16 1 := by decide +kernel
private theorem r2685G146 : Budget r2685Packed 2685 r2685Den 2336 16 1 := by decide +kernel
private theorem r2685G147 : Budget r2685Packed 2685 r2685Den 2352 16 1 := by decide +kernel
private theorem r2685G148 : Budget r2685Packed 2685 r2685Den 2368 16 1 := by decide +kernel
private theorem r2685G149 : Budget r2685Packed 2685 r2685Den 2384 16 29 := by decide +kernel
private theorem r2685G150 : Budget r2685Packed 2685 r2685Den 2400 16 37 := by decide +kernel
private theorem r2685G151 : Budget r2685Packed 2685 r2685Den 2416 16 24 := by decide +kernel
private theorem r2685G152 : Budget r2685Packed 2685 r2685Den 2432 16 23 := by decide +kernel
private theorem r2685G153 : Budget r2685Packed 2685 r2685Den 2448 16 18 := by decide +kernel
private theorem r2685G154 : Budget r2685Packed 2685 r2685Den 2464 16 16 := by decide +kernel
private theorem r2685G155 : Budget r2685Packed 2685 r2685Den 2480 16 19 := by decide +kernel
private theorem r2685G156 : Budget r2685Packed 2685 r2685Den 2496 16 16 := by decide +kernel
private theorem r2685G157 : Budget r2685Packed 2685 r2685Den 2512 16 26 := by decide +kernel
private theorem r2685G158 : Budget r2685Packed 2685 r2685Den 2528 16 13 := by decide +kernel
private theorem r2685G159 : Budget r2685Packed 2685 r2685Den 2544 16 31 := by decide +kernel
private theorem r2685G160 : Budget r2685Packed 2685 r2685Den 2560 16 44 := by decide +kernel
private theorem r2685G161 : Budget r2685Packed 2685 r2685Den 2576 16 47 := by decide +kernel
private theorem r2685G162 : Budget r2685Packed 2685 r2685Den 2592 16 43 := by decide +kernel
private theorem r2685G163 : Budget r2685Packed 2685 r2685Den 2608 16 97 := by decide +kernel
private theorem r2685G164 : Budget r2685Packed 2685 r2685Den 2624 16 115 := by decide +kernel
private theorem r2685G165 : Budget r2685Packed 2685 r2685Den 2640 16 188 := by decide +kernel
private theorem r2685G166 : Budget r2685Packed 2685 r2685Den 2656 16 122 := by decide +kernel
private theorem r2685G167 : Budget r2685Packed 2685 r2685Den 2672 16 104 := by decide +kernel
private theorem r2685G168 : Budget r2685Packed 2685 r2685Den 2688 16 4 := by decide +kernel
private theorem r2685G169 : Budget r2685Packed 2685 r2685Den 2704 4 0 := by decide +kernel
private theorem r2685S2304N32 : Budget r2685Packed 2685 r2685Den 2304 32 2 := @join r2685Packed 2685 r2685Den 2304 16 16 1 1 r2685G144 r2685G145
private theorem r2685S2336N32 : Budget r2685Packed 2685 r2685Den 2336 32 2 := @join r2685Packed 2685 r2685Den 2336 16 16 1 1 r2685G146 r2685G147
private theorem r2685S2368N32 : Budget r2685Packed 2685 r2685Den 2368 32 30 := @join r2685Packed 2685 r2685Den 2368 16 16 1 29 r2685G148 r2685G149
private theorem r2685S2400N32 : Budget r2685Packed 2685 r2685Den 2400 32 61 := @join r2685Packed 2685 r2685Den 2400 16 16 37 24 r2685G150 r2685G151
private theorem r2685S2432N32 : Budget r2685Packed 2685 r2685Den 2432 32 41 := @join r2685Packed 2685 r2685Den 2432 16 16 23 18 r2685G152 r2685G153
private theorem r2685S2464N32 : Budget r2685Packed 2685 r2685Den 2464 32 35 := @join r2685Packed 2685 r2685Den 2464 16 16 16 19 r2685G154 r2685G155
private theorem r2685S2496N32 : Budget r2685Packed 2685 r2685Den 2496 32 42 := @join r2685Packed 2685 r2685Den 2496 16 16 16 26 r2685G156 r2685G157
private theorem r2685S2528N32 : Budget r2685Packed 2685 r2685Den 2528 32 44 := @join r2685Packed 2685 r2685Den 2528 16 16 13 31 r2685G158 r2685G159
private theorem r2685S2560N32 : Budget r2685Packed 2685 r2685Den 2560 32 91 := @join r2685Packed 2685 r2685Den 2560 16 16 44 47 r2685G160 r2685G161
private theorem r2685S2592N32 : Budget r2685Packed 2685 r2685Den 2592 32 140 := @join r2685Packed 2685 r2685Den 2592 16 16 43 97 r2685G162 r2685G163
private theorem r2685S2624N32 : Budget r2685Packed 2685 r2685Den 2624 32 303 := @join r2685Packed 2685 r2685Den 2624 16 16 115 188 r2685G164 r2685G165
private theorem r2685S2656N32 : Budget r2685Packed 2685 r2685Den 2656 32 226 := @join r2685Packed 2685 r2685Den 2656 16 16 122 104 r2685G166 r2685G167
private theorem r2685S2688N20 : Budget r2685Packed 2685 r2685Den 2688 20 4 := @join r2685Packed 2685 r2685Den 2688 16 4 4 0 r2685G168 r2685G169
private theorem r2685S2304N64 : Budget r2685Packed 2685 r2685Den 2304 64 4 := @join r2685Packed 2685 r2685Den 2304 32 32 2 2 r2685S2304N32 r2685S2336N32
private theorem r2685S2368N64 : Budget r2685Packed 2685 r2685Den 2368 64 91 := @join r2685Packed 2685 r2685Den 2368 32 32 30 61 r2685S2368N32 r2685S2400N32
private theorem r2685S2432N64 : Budget r2685Packed 2685 r2685Den 2432 64 76 := @join r2685Packed 2685 r2685Den 2432 32 32 41 35 r2685S2432N32 r2685S2464N32
private theorem r2685S2496N64 : Budget r2685Packed 2685 r2685Den 2496 64 86 := @join r2685Packed 2685 r2685Den 2496 32 32 42 44 r2685S2496N32 r2685S2528N32
private theorem r2685S2560N64 : Budget r2685Packed 2685 r2685Den 2560 64 231 := @join r2685Packed 2685 r2685Den 2560 32 32 91 140 r2685S2560N32 r2685S2592N32
private theorem r2685S2624N64 : Budget r2685Packed 2685 r2685Den 2624 64 529 := @join r2685Packed 2685 r2685Den 2624 32 32 303 226 r2685S2624N32 r2685S2656N32
private theorem r2685S2304N128 : Budget r2685Packed 2685 r2685Den 2304 128 95 := @join r2685Packed 2685 r2685Den 2304 64 64 4 91 r2685S2304N64 r2685S2368N64
private theorem r2685S2432N128 : Budget r2685Packed 2685 r2685Den 2432 128 162 := @join r2685Packed 2685 r2685Den 2432 64 64 76 86 r2685S2432N64 r2685S2496N64
private theorem r2685S2560N128 : Budget r2685Packed 2685 r2685Den 2560 128 760 := @join r2685Packed 2685 r2685Den 2560 64 64 231 529 r2685S2560N64 r2685S2624N64
private theorem r2685S2304N256 : Budget r2685Packed 2685 r2685Den 2304 256 257 := @join r2685Packed 2685 r2685Den 2304 128 128 95 162 r2685S2304N128 r2685S2432N128
private theorem r2685S2560N148 : Budget r2685Packed 2685 r2685Den 2560 148 764 := @join r2685Packed 2685 r2685Den 2560 128 20 760 4 r2685S2560N128 r2685S2688N20
private theorem r2685S2304N404 : Budget r2685Packed 2685 r2685Den 2304 404 1021 := @join r2685Packed 2685 r2685Den 2304 256 148 257 764 r2685S2304N256 r2685S2560N148
theorem r2685Part3 : Budget r2685Packed 2685 r2685Den 2304 404 1021 := r2685S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
