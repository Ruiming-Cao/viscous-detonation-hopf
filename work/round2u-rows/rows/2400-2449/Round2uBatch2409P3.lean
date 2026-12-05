import Round2uBatch2409Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2409G144 : Budget r2409Packed 2409 r2409Den 2304 16 1 := by decide +kernel
private theorem r2409G145 : Budget r2409Packed 2409 r2409Den 2320 16 1 := by decide +kernel
private theorem r2409G146 : Budget r2409Packed 2409 r2409Den 2336 16 1 := by decide +kernel
private theorem r2409G147 : Budget r2409Packed 2409 r2409Den 2352 16 1 := by decide +kernel
private theorem r2409G148 : Budget r2409Packed 2409 r2409Den 2368 16 2 := by decide +kernel
private theorem r2409G149 : Budget r2409Packed 2409 r2409Den 2384 16 54 := by decide +kernel
private theorem r2409G150 : Budget r2409Packed 2409 r2409Den 2400 16 32 := by decide +kernel
private theorem r2409G151 : Budget r2409Packed 2409 r2409Den 2416 16 25 := by decide +kernel
private theorem r2409G152 : Budget r2409Packed 2409 r2409Den 2432 16 29 := by decide +kernel
private theorem r2409G153 : Budget r2409Packed 2409 r2409Den 2448 16 17 := by decide +kernel
private theorem r2409G154 : Budget r2409Packed 2409 r2409Den 2464 16 14 := by decide +kernel
private theorem r2409G155 : Budget r2409Packed 2409 r2409Den 2480 16 10 := by decide +kernel
private theorem r2409G156 : Budget r2409Packed 2409 r2409Den 2496 16 18 := by decide +kernel
private theorem r2409G157 : Budget r2409Packed 2409 r2409Den 2512 16 23 := by decide +kernel
private theorem r2409G158 : Budget r2409Packed 2409 r2409Den 2528 16 26 := by decide +kernel
private theorem r2409G159 : Budget r2409Packed 2409 r2409Den 2544 16 48 := by decide +kernel
private theorem r2409G160 : Budget r2409Packed 2409 r2409Den 2560 16 60 := by decide +kernel
private theorem r2409G161 : Budget r2409Packed 2409 r2409Den 2576 16 60 := by decide +kernel
private theorem r2409G162 : Budget r2409Packed 2409 r2409Den 2592 16 127 := by decide +kernel
private theorem r2409G163 : Budget r2409Packed 2409 r2409Den 2608 16 87 := by decide +kernel
private theorem r2409G164 : Budget r2409Packed 2409 r2409Den 2624 16 132 := by decide +kernel
private theorem r2409G165 : Budget r2409Packed 2409 r2409Den 2640 16 105 := by decide +kernel
private theorem r2409G166 : Budget r2409Packed 2409 r2409Den 2656 16 160 := by decide +kernel
private theorem r2409G167 : Budget r2409Packed 2409 r2409Den 2672 16 159 := by decide +kernel
private theorem r2409G168 : Budget r2409Packed 2409 r2409Den 2688 16 6 := by decide +kernel
private theorem r2409G169 : Budget r2409Packed 2409 r2409Den 2704 4 0 := by decide +kernel
private theorem r2409S2304N32 : Budget r2409Packed 2409 r2409Den 2304 32 2 := @join r2409Packed 2409 r2409Den 2304 16 16 1 1 r2409G144 r2409G145
private theorem r2409S2336N32 : Budget r2409Packed 2409 r2409Den 2336 32 2 := @join r2409Packed 2409 r2409Den 2336 16 16 1 1 r2409G146 r2409G147
private theorem r2409S2368N32 : Budget r2409Packed 2409 r2409Den 2368 32 56 := @join r2409Packed 2409 r2409Den 2368 16 16 2 54 r2409G148 r2409G149
private theorem r2409S2400N32 : Budget r2409Packed 2409 r2409Den 2400 32 57 := @join r2409Packed 2409 r2409Den 2400 16 16 32 25 r2409G150 r2409G151
private theorem r2409S2432N32 : Budget r2409Packed 2409 r2409Den 2432 32 46 := @join r2409Packed 2409 r2409Den 2432 16 16 29 17 r2409G152 r2409G153
private theorem r2409S2464N32 : Budget r2409Packed 2409 r2409Den 2464 32 24 := @join r2409Packed 2409 r2409Den 2464 16 16 14 10 r2409G154 r2409G155
private theorem r2409S2496N32 : Budget r2409Packed 2409 r2409Den 2496 32 41 := @join r2409Packed 2409 r2409Den 2496 16 16 18 23 r2409G156 r2409G157
private theorem r2409S2528N32 : Budget r2409Packed 2409 r2409Den 2528 32 74 := @join r2409Packed 2409 r2409Den 2528 16 16 26 48 r2409G158 r2409G159
private theorem r2409S2560N32 : Budget r2409Packed 2409 r2409Den 2560 32 120 := @join r2409Packed 2409 r2409Den 2560 16 16 60 60 r2409G160 r2409G161
private theorem r2409S2592N32 : Budget r2409Packed 2409 r2409Den 2592 32 214 := @join r2409Packed 2409 r2409Den 2592 16 16 127 87 r2409G162 r2409G163
private theorem r2409S2624N32 : Budget r2409Packed 2409 r2409Den 2624 32 237 := @join r2409Packed 2409 r2409Den 2624 16 16 132 105 r2409G164 r2409G165
private theorem r2409S2656N32 : Budget r2409Packed 2409 r2409Den 2656 32 319 := @join r2409Packed 2409 r2409Den 2656 16 16 160 159 r2409G166 r2409G167
private theorem r2409S2688N20 : Budget r2409Packed 2409 r2409Den 2688 20 6 := @join r2409Packed 2409 r2409Den 2688 16 4 6 0 r2409G168 r2409G169
private theorem r2409S2304N64 : Budget r2409Packed 2409 r2409Den 2304 64 4 := @join r2409Packed 2409 r2409Den 2304 32 32 2 2 r2409S2304N32 r2409S2336N32
private theorem r2409S2368N64 : Budget r2409Packed 2409 r2409Den 2368 64 113 := @join r2409Packed 2409 r2409Den 2368 32 32 56 57 r2409S2368N32 r2409S2400N32
private theorem r2409S2432N64 : Budget r2409Packed 2409 r2409Den 2432 64 70 := @join r2409Packed 2409 r2409Den 2432 32 32 46 24 r2409S2432N32 r2409S2464N32
private theorem r2409S2496N64 : Budget r2409Packed 2409 r2409Den 2496 64 115 := @join r2409Packed 2409 r2409Den 2496 32 32 41 74 r2409S2496N32 r2409S2528N32
private theorem r2409S2560N64 : Budget r2409Packed 2409 r2409Den 2560 64 334 := @join r2409Packed 2409 r2409Den 2560 32 32 120 214 r2409S2560N32 r2409S2592N32
private theorem r2409S2624N64 : Budget r2409Packed 2409 r2409Den 2624 64 556 := @join r2409Packed 2409 r2409Den 2624 32 32 237 319 r2409S2624N32 r2409S2656N32
private theorem r2409S2304N128 : Budget r2409Packed 2409 r2409Den 2304 128 117 := @join r2409Packed 2409 r2409Den 2304 64 64 4 113 r2409S2304N64 r2409S2368N64
private theorem r2409S2432N128 : Budget r2409Packed 2409 r2409Den 2432 128 185 := @join r2409Packed 2409 r2409Den 2432 64 64 70 115 r2409S2432N64 r2409S2496N64
private theorem r2409S2560N128 : Budget r2409Packed 2409 r2409Den 2560 128 890 := @join r2409Packed 2409 r2409Den 2560 64 64 334 556 r2409S2560N64 r2409S2624N64
private theorem r2409S2304N256 : Budget r2409Packed 2409 r2409Den 2304 256 302 := @join r2409Packed 2409 r2409Den 2304 128 128 117 185 r2409S2304N128 r2409S2432N128
private theorem r2409S2560N148 : Budget r2409Packed 2409 r2409Den 2560 148 896 := @join r2409Packed 2409 r2409Den 2560 128 20 890 6 r2409S2560N128 r2409S2688N20
private theorem r2409S2304N404 : Budget r2409Packed 2409 r2409Den 2304 404 1198 := @join r2409Packed 2409 r2409Den 2304 256 148 302 896 r2409S2304N256 r2409S2560N148
theorem r2409Part3 : Budget r2409Packed 2409 r2409Den 2304 404 1198 := r2409S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
