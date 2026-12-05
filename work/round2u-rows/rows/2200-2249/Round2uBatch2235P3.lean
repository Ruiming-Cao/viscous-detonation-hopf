import Round2uBatch2235Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2235G144 : Budget r2235Packed 2235 r2235Den 2304 16 3 := by decide +kernel
private theorem r2235G145 : Budget r2235Packed 2235 r2235Den 2320 16 2 := by decide +kernel
private theorem r2235G146 : Budget r2235Packed 2235 r2235Den 2336 16 1 := by decide +kernel
private theorem r2235G147 : Budget r2235Packed 2235 r2235Den 2352 16 1 := by decide +kernel
private theorem r2235G148 : Budget r2235Packed 2235 r2235Den 2368 16 1 := by decide +kernel
private theorem r2235G149 : Budget r2235Packed 2235 r2235Den 2384 16 1 := by decide +kernel
private theorem r2235G150 : Budget r2235Packed 2235 r2235Den 2400 16 1 := by decide +kernel
private theorem r2235G151 : Budget r2235Packed 2235 r2235Den 2416 16 1 := by decide +kernel
private theorem r2235G152 : Budget r2235Packed 2235 r2235Den 2432 16 1 := by decide +kernel
private theorem r2235G153 : Budget r2235Packed 2235 r2235Den 2448 16 1 := by decide +kernel
private theorem r2235G154 : Budget r2235Packed 2235 r2235Den 2464 16 1 := by decide +kernel
private theorem r2235G155 : Budget r2235Packed 2235 r2235Den 2480 16 1 := by decide +kernel
private theorem r2235G156 : Budget r2235Packed 2235 r2235Den 2496 16 1 := by decide +kernel
private theorem r2235G157 : Budget r2235Packed 2235 r2235Den 2512 16 1 := by decide +kernel
private theorem r2235G158 : Budget r2235Packed 2235 r2235Den 2528 16 1 := by decide +kernel
private theorem r2235G159 : Budget r2235Packed 2235 r2235Den 2544 16 1 := by decide +kernel
private theorem r2235G160 : Budget r2235Packed 2235 r2235Den 2560 16 1 := by decide +kernel
private theorem r2235G161 : Budget r2235Packed 2235 r2235Den 2576 16 1 := by decide +kernel
private theorem r2235G162 : Budget r2235Packed 2235 r2235Den 2592 16 1 := by decide +kernel
private theorem r2235G163 : Budget r2235Packed 2235 r2235Den 2608 16 1 := by decide +kernel
private theorem r2235G164 : Budget r2235Packed 2235 r2235Den 2624 16 2 := by decide +kernel
private theorem r2235G165 : Budget r2235Packed 2235 r2235Den 2640 16 1 := by decide +kernel
private theorem r2235G166 : Budget r2235Packed 2235 r2235Den 2656 16 3 := by decide +kernel
private theorem r2235G167 : Budget r2235Packed 2235 r2235Den 2672 16 2 := by decide +kernel
private theorem r2235G168 : Budget r2235Packed 2235 r2235Den 2688 16 1 := by decide +kernel
private theorem r2235G169 : Budget r2235Packed 2235 r2235Den 2704 4 0 := by decide +kernel
private theorem r2235S2304N32 : Budget r2235Packed 2235 r2235Den 2304 32 5 := @join r2235Packed 2235 r2235Den 2304 16 16 3 2 r2235G144 r2235G145
private theorem r2235S2336N32 : Budget r2235Packed 2235 r2235Den 2336 32 2 := @join r2235Packed 2235 r2235Den 2336 16 16 1 1 r2235G146 r2235G147
private theorem r2235S2368N32 : Budget r2235Packed 2235 r2235Den 2368 32 2 := @join r2235Packed 2235 r2235Den 2368 16 16 1 1 r2235G148 r2235G149
private theorem r2235S2400N32 : Budget r2235Packed 2235 r2235Den 2400 32 2 := @join r2235Packed 2235 r2235Den 2400 16 16 1 1 r2235G150 r2235G151
private theorem r2235S2432N32 : Budget r2235Packed 2235 r2235Den 2432 32 2 := @join r2235Packed 2235 r2235Den 2432 16 16 1 1 r2235G152 r2235G153
private theorem r2235S2464N32 : Budget r2235Packed 2235 r2235Den 2464 32 2 := @join r2235Packed 2235 r2235Den 2464 16 16 1 1 r2235G154 r2235G155
private theorem r2235S2496N32 : Budget r2235Packed 2235 r2235Den 2496 32 2 := @join r2235Packed 2235 r2235Den 2496 16 16 1 1 r2235G156 r2235G157
private theorem r2235S2528N32 : Budget r2235Packed 2235 r2235Den 2528 32 2 := @join r2235Packed 2235 r2235Den 2528 16 16 1 1 r2235G158 r2235G159
private theorem r2235S2560N32 : Budget r2235Packed 2235 r2235Den 2560 32 2 := @join r2235Packed 2235 r2235Den 2560 16 16 1 1 r2235G160 r2235G161
private theorem r2235S2592N32 : Budget r2235Packed 2235 r2235Den 2592 32 2 := @join r2235Packed 2235 r2235Den 2592 16 16 1 1 r2235G162 r2235G163
private theorem r2235S2624N32 : Budget r2235Packed 2235 r2235Den 2624 32 3 := @join r2235Packed 2235 r2235Den 2624 16 16 2 1 r2235G164 r2235G165
private theorem r2235S2656N32 : Budget r2235Packed 2235 r2235Den 2656 32 5 := @join r2235Packed 2235 r2235Den 2656 16 16 3 2 r2235G166 r2235G167
private theorem r2235S2688N20 : Budget r2235Packed 2235 r2235Den 2688 20 1 := @join r2235Packed 2235 r2235Den 2688 16 4 1 0 r2235G168 r2235G169
private theorem r2235S2304N64 : Budget r2235Packed 2235 r2235Den 2304 64 7 := @join r2235Packed 2235 r2235Den 2304 32 32 5 2 r2235S2304N32 r2235S2336N32
private theorem r2235S2368N64 : Budget r2235Packed 2235 r2235Den 2368 64 4 := @join r2235Packed 2235 r2235Den 2368 32 32 2 2 r2235S2368N32 r2235S2400N32
private theorem r2235S2432N64 : Budget r2235Packed 2235 r2235Den 2432 64 4 := @join r2235Packed 2235 r2235Den 2432 32 32 2 2 r2235S2432N32 r2235S2464N32
private theorem r2235S2496N64 : Budget r2235Packed 2235 r2235Den 2496 64 4 := @join r2235Packed 2235 r2235Den 2496 32 32 2 2 r2235S2496N32 r2235S2528N32
private theorem r2235S2560N64 : Budget r2235Packed 2235 r2235Den 2560 64 4 := @join r2235Packed 2235 r2235Den 2560 32 32 2 2 r2235S2560N32 r2235S2592N32
private theorem r2235S2624N64 : Budget r2235Packed 2235 r2235Den 2624 64 8 := @join r2235Packed 2235 r2235Den 2624 32 32 3 5 r2235S2624N32 r2235S2656N32
private theorem r2235S2304N128 : Budget r2235Packed 2235 r2235Den 2304 128 11 := @join r2235Packed 2235 r2235Den 2304 64 64 7 4 r2235S2304N64 r2235S2368N64
private theorem r2235S2432N128 : Budget r2235Packed 2235 r2235Den 2432 128 8 := @join r2235Packed 2235 r2235Den 2432 64 64 4 4 r2235S2432N64 r2235S2496N64
private theorem r2235S2560N128 : Budget r2235Packed 2235 r2235Den 2560 128 12 := @join r2235Packed 2235 r2235Den 2560 64 64 4 8 r2235S2560N64 r2235S2624N64
private theorem r2235S2304N256 : Budget r2235Packed 2235 r2235Den 2304 256 19 := @join r2235Packed 2235 r2235Den 2304 128 128 11 8 r2235S2304N128 r2235S2432N128
private theorem r2235S2560N148 : Budget r2235Packed 2235 r2235Den 2560 148 13 := @join r2235Packed 2235 r2235Den 2560 128 20 12 1 r2235S2560N128 r2235S2688N20
private theorem r2235S2304N404 : Budget r2235Packed 2235 r2235Den 2304 404 32 := @join r2235Packed 2235 r2235Den 2304 256 148 19 13 r2235S2304N256 r2235S2560N148
theorem r2235Part3 : Budget r2235Packed 2235 r2235Den 2304 404 32 := r2235S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
