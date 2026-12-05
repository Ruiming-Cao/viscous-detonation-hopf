import Round2uBatch2496Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2496G144 : Budget r2496Packed 2496 r2496Den 2304 16 1 := by decide +kernel
private theorem r2496G145 : Budget r2496Packed 2496 r2496Den 2320 16 1 := by decide +kernel
private theorem r2496G146 : Budget r2496Packed 2496 r2496Den 2336 16 1 := by decide +kernel
private theorem r2496G147 : Budget r2496Packed 2496 r2496Den 2352 16 1 := by decide +kernel
private theorem r2496G148 : Budget r2496Packed 2496 r2496Den 2368 16 2 := by decide +kernel
private theorem r2496G149 : Budget r2496Packed 2496 r2496Den 2384 16 39 := by decide +kernel
private theorem r2496G150 : Budget r2496Packed 2496 r2496Den 2400 16 44 := by decide +kernel
private theorem r2496G151 : Budget r2496Packed 2496 r2496Den 2416 16 28 := by decide +kernel
private theorem r2496G152 : Budget r2496Packed 2496 r2496Den 2432 16 32 := by decide +kernel
private theorem r2496G153 : Budget r2496Packed 2496 r2496Den 2448 16 25 := by decide +kernel
private theorem r2496G154 : Budget r2496Packed 2496 r2496Den 2464 16 27 := by decide +kernel
private theorem r2496G155 : Budget r2496Packed 2496 r2496Den 2480 16 24 := by decide +kernel
private theorem r2496G156 : Budget r2496Packed 2496 r2496Den 2496 16 22 := by decide +kernel
private theorem r2496G157 : Budget r2496Packed 2496 r2496Den 2512 16 15 := by decide +kernel
private theorem r2496G158 : Budget r2496Packed 2496 r2496Den 2528 16 24 := by decide +kernel
private theorem r2496G159 : Budget r2496Packed 2496 r2496Den 2544 16 35 := by decide +kernel
private theorem r2496G160 : Budget r2496Packed 2496 r2496Den 2560 16 43 := by decide +kernel
private theorem r2496G161 : Budget r2496Packed 2496 r2496Den 2576 16 71 := by decide +kernel
private theorem r2496G162 : Budget r2496Packed 2496 r2496Den 2592 16 92 := by decide +kernel
private theorem r2496G163 : Budget r2496Packed 2496 r2496Den 2608 16 115 := by decide +kernel
private theorem r2496G164 : Budget r2496Packed 2496 r2496Den 2624 16 120 := by decide +kernel
private theorem r2496G165 : Budget r2496Packed 2496 r2496Den 2640 16 160 := by decide +kernel
private theorem r2496G166 : Budget r2496Packed 2496 r2496Den 2656 16 184 := by decide +kernel
private theorem r2496G167 : Budget r2496Packed 2496 r2496Den 2672 16 127 := by decide +kernel
private theorem r2496G168 : Budget r2496Packed 2496 r2496Den 2688 16 4 := by decide +kernel
private theorem r2496G169 : Budget r2496Packed 2496 r2496Den 2704 4 0 := by decide +kernel
private theorem r2496S2304N32 : Budget r2496Packed 2496 r2496Den 2304 32 2 := @join r2496Packed 2496 r2496Den 2304 16 16 1 1 r2496G144 r2496G145
private theorem r2496S2336N32 : Budget r2496Packed 2496 r2496Den 2336 32 2 := @join r2496Packed 2496 r2496Den 2336 16 16 1 1 r2496G146 r2496G147
private theorem r2496S2368N32 : Budget r2496Packed 2496 r2496Den 2368 32 41 := @join r2496Packed 2496 r2496Den 2368 16 16 2 39 r2496G148 r2496G149
private theorem r2496S2400N32 : Budget r2496Packed 2496 r2496Den 2400 32 72 := @join r2496Packed 2496 r2496Den 2400 16 16 44 28 r2496G150 r2496G151
private theorem r2496S2432N32 : Budget r2496Packed 2496 r2496Den 2432 32 57 := @join r2496Packed 2496 r2496Den 2432 16 16 32 25 r2496G152 r2496G153
private theorem r2496S2464N32 : Budget r2496Packed 2496 r2496Den 2464 32 51 := @join r2496Packed 2496 r2496Den 2464 16 16 27 24 r2496G154 r2496G155
private theorem r2496S2496N32 : Budget r2496Packed 2496 r2496Den 2496 32 37 := @join r2496Packed 2496 r2496Den 2496 16 16 22 15 r2496G156 r2496G157
private theorem r2496S2528N32 : Budget r2496Packed 2496 r2496Den 2528 32 59 := @join r2496Packed 2496 r2496Den 2528 16 16 24 35 r2496G158 r2496G159
private theorem r2496S2560N32 : Budget r2496Packed 2496 r2496Den 2560 32 114 := @join r2496Packed 2496 r2496Den 2560 16 16 43 71 r2496G160 r2496G161
private theorem r2496S2592N32 : Budget r2496Packed 2496 r2496Den 2592 32 207 := @join r2496Packed 2496 r2496Den 2592 16 16 92 115 r2496G162 r2496G163
private theorem r2496S2624N32 : Budget r2496Packed 2496 r2496Den 2624 32 280 := @join r2496Packed 2496 r2496Den 2624 16 16 120 160 r2496G164 r2496G165
private theorem r2496S2656N32 : Budget r2496Packed 2496 r2496Den 2656 32 311 := @join r2496Packed 2496 r2496Den 2656 16 16 184 127 r2496G166 r2496G167
private theorem r2496S2688N20 : Budget r2496Packed 2496 r2496Den 2688 20 4 := @join r2496Packed 2496 r2496Den 2688 16 4 4 0 r2496G168 r2496G169
private theorem r2496S2304N64 : Budget r2496Packed 2496 r2496Den 2304 64 4 := @join r2496Packed 2496 r2496Den 2304 32 32 2 2 r2496S2304N32 r2496S2336N32
private theorem r2496S2368N64 : Budget r2496Packed 2496 r2496Den 2368 64 113 := @join r2496Packed 2496 r2496Den 2368 32 32 41 72 r2496S2368N32 r2496S2400N32
private theorem r2496S2432N64 : Budget r2496Packed 2496 r2496Den 2432 64 108 := @join r2496Packed 2496 r2496Den 2432 32 32 57 51 r2496S2432N32 r2496S2464N32
private theorem r2496S2496N64 : Budget r2496Packed 2496 r2496Den 2496 64 96 := @join r2496Packed 2496 r2496Den 2496 32 32 37 59 r2496S2496N32 r2496S2528N32
private theorem r2496S2560N64 : Budget r2496Packed 2496 r2496Den 2560 64 321 := @join r2496Packed 2496 r2496Den 2560 32 32 114 207 r2496S2560N32 r2496S2592N32
private theorem r2496S2624N64 : Budget r2496Packed 2496 r2496Den 2624 64 591 := @join r2496Packed 2496 r2496Den 2624 32 32 280 311 r2496S2624N32 r2496S2656N32
private theorem r2496S2304N128 : Budget r2496Packed 2496 r2496Den 2304 128 117 := @join r2496Packed 2496 r2496Den 2304 64 64 4 113 r2496S2304N64 r2496S2368N64
private theorem r2496S2432N128 : Budget r2496Packed 2496 r2496Den 2432 128 204 := @join r2496Packed 2496 r2496Den 2432 64 64 108 96 r2496S2432N64 r2496S2496N64
private theorem r2496S2560N128 : Budget r2496Packed 2496 r2496Den 2560 128 912 := @join r2496Packed 2496 r2496Den 2560 64 64 321 591 r2496S2560N64 r2496S2624N64
private theorem r2496S2304N256 : Budget r2496Packed 2496 r2496Den 2304 256 321 := @join r2496Packed 2496 r2496Den 2304 128 128 117 204 r2496S2304N128 r2496S2432N128
private theorem r2496S2560N148 : Budget r2496Packed 2496 r2496Den 2560 148 916 := @join r2496Packed 2496 r2496Den 2560 128 20 912 4 r2496S2560N128 r2496S2688N20
private theorem r2496S2304N404 : Budget r2496Packed 2496 r2496Den 2304 404 1237 := @join r2496Packed 2496 r2496Den 2304 256 148 321 916 r2496S2304N256 r2496S2560N148
theorem r2496Part3 : Budget r2496Packed 2496 r2496Den 2304 404 1237 := r2496S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
