import Round2uBatch2329Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2329G144 : Budget r2329Packed 2329 r2329Den 2304 16 4 := by decide +kernel
private theorem r2329G145 : Budget r2329Packed 2329 r2329Den 2320 16 39 := by decide +kernel
private theorem r2329G146 : Budget r2329Packed 2329 r2329Den 2336 16 24 := by decide +kernel
private theorem r2329G147 : Budget r2329Packed 2329 r2329Den 2352 16 11 := by decide +kernel
private theorem r2329G148 : Budget r2329Packed 2329 r2329Den 2368 16 9 := by decide +kernel
private theorem r2329G149 : Budget r2329Packed 2329 r2329Den 2384 16 7 := by decide +kernel
private theorem r2329G150 : Budget r2329Packed 2329 r2329Den 2400 16 6 := by decide +kernel
private theorem r2329G151 : Budget r2329Packed 2329 r2329Den 2416 16 4 := by decide +kernel
private theorem r2329G152 : Budget r2329Packed 2329 r2329Den 2432 16 4 := by decide +kernel
private theorem r2329G153 : Budget r2329Packed 2329 r2329Den 2448 16 3 := by decide +kernel
private theorem r2329G154 : Budget r2329Packed 2329 r2329Den 2464 16 3 := by decide +kernel
private theorem r2329G155 : Budget r2329Packed 2329 r2329Den 2480 16 3 := by decide +kernel
private theorem r2329G156 : Budget r2329Packed 2329 r2329Den 2496 16 4 := by decide +kernel
private theorem r2329G157 : Budget r2329Packed 2329 r2329Den 2512 16 2 := by decide +kernel
private theorem r2329G158 : Budget r2329Packed 2329 r2329Den 2528 16 6 := by decide +kernel
private theorem r2329G159 : Budget r2329Packed 2329 r2329Den 2544 16 10 := by decide +kernel
private theorem r2329G160 : Budget r2329Packed 2329 r2329Den 2560 16 6 := by decide +kernel
private theorem r2329G161 : Budget r2329Packed 2329 r2329Den 2576 16 8 := by decide +kernel
private theorem r2329G162 : Budget r2329Packed 2329 r2329Den 2592 16 13 := by decide +kernel
private theorem r2329G163 : Budget r2329Packed 2329 r2329Den 2608 16 21 := by decide +kernel
private theorem r2329G164 : Budget r2329Packed 2329 r2329Den 2624 16 17 := by decide +kernel
private theorem r2329G165 : Budget r2329Packed 2329 r2329Den 2640 16 23 := by decide +kernel
private theorem r2329G166 : Budget r2329Packed 2329 r2329Den 2656 16 22 := by decide +kernel
private theorem r2329G167 : Budget r2329Packed 2329 r2329Den 2672 16 41 := by decide +kernel
private theorem r2329G168 : Budget r2329Packed 2329 r2329Den 2688 16 1 := by decide +kernel
private theorem r2329G169 : Budget r2329Packed 2329 r2329Den 2704 4 0 := by decide +kernel
private theorem r2329S2304N32 : Budget r2329Packed 2329 r2329Den 2304 32 43 := @join r2329Packed 2329 r2329Den 2304 16 16 4 39 r2329G144 r2329G145
private theorem r2329S2336N32 : Budget r2329Packed 2329 r2329Den 2336 32 35 := @join r2329Packed 2329 r2329Den 2336 16 16 24 11 r2329G146 r2329G147
private theorem r2329S2368N32 : Budget r2329Packed 2329 r2329Den 2368 32 16 := @join r2329Packed 2329 r2329Den 2368 16 16 9 7 r2329G148 r2329G149
private theorem r2329S2400N32 : Budget r2329Packed 2329 r2329Den 2400 32 10 := @join r2329Packed 2329 r2329Den 2400 16 16 6 4 r2329G150 r2329G151
private theorem r2329S2432N32 : Budget r2329Packed 2329 r2329Den 2432 32 7 := @join r2329Packed 2329 r2329Den 2432 16 16 4 3 r2329G152 r2329G153
private theorem r2329S2464N32 : Budget r2329Packed 2329 r2329Den 2464 32 6 := @join r2329Packed 2329 r2329Den 2464 16 16 3 3 r2329G154 r2329G155
private theorem r2329S2496N32 : Budget r2329Packed 2329 r2329Den 2496 32 6 := @join r2329Packed 2329 r2329Den 2496 16 16 4 2 r2329G156 r2329G157
private theorem r2329S2528N32 : Budget r2329Packed 2329 r2329Den 2528 32 16 := @join r2329Packed 2329 r2329Den 2528 16 16 6 10 r2329G158 r2329G159
private theorem r2329S2560N32 : Budget r2329Packed 2329 r2329Den 2560 32 14 := @join r2329Packed 2329 r2329Den 2560 16 16 6 8 r2329G160 r2329G161
private theorem r2329S2592N32 : Budget r2329Packed 2329 r2329Den 2592 32 34 := @join r2329Packed 2329 r2329Den 2592 16 16 13 21 r2329G162 r2329G163
private theorem r2329S2624N32 : Budget r2329Packed 2329 r2329Den 2624 32 40 := @join r2329Packed 2329 r2329Den 2624 16 16 17 23 r2329G164 r2329G165
private theorem r2329S2656N32 : Budget r2329Packed 2329 r2329Den 2656 32 63 := @join r2329Packed 2329 r2329Den 2656 16 16 22 41 r2329G166 r2329G167
private theorem r2329S2688N20 : Budget r2329Packed 2329 r2329Den 2688 20 1 := @join r2329Packed 2329 r2329Den 2688 16 4 1 0 r2329G168 r2329G169
private theorem r2329S2304N64 : Budget r2329Packed 2329 r2329Den 2304 64 78 := @join r2329Packed 2329 r2329Den 2304 32 32 43 35 r2329S2304N32 r2329S2336N32
private theorem r2329S2368N64 : Budget r2329Packed 2329 r2329Den 2368 64 26 := @join r2329Packed 2329 r2329Den 2368 32 32 16 10 r2329S2368N32 r2329S2400N32
private theorem r2329S2432N64 : Budget r2329Packed 2329 r2329Den 2432 64 13 := @join r2329Packed 2329 r2329Den 2432 32 32 7 6 r2329S2432N32 r2329S2464N32
private theorem r2329S2496N64 : Budget r2329Packed 2329 r2329Den 2496 64 22 := @join r2329Packed 2329 r2329Den 2496 32 32 6 16 r2329S2496N32 r2329S2528N32
private theorem r2329S2560N64 : Budget r2329Packed 2329 r2329Den 2560 64 48 := @join r2329Packed 2329 r2329Den 2560 32 32 14 34 r2329S2560N32 r2329S2592N32
private theorem r2329S2624N64 : Budget r2329Packed 2329 r2329Den 2624 64 103 := @join r2329Packed 2329 r2329Den 2624 32 32 40 63 r2329S2624N32 r2329S2656N32
private theorem r2329S2304N128 : Budget r2329Packed 2329 r2329Den 2304 128 104 := @join r2329Packed 2329 r2329Den 2304 64 64 78 26 r2329S2304N64 r2329S2368N64
private theorem r2329S2432N128 : Budget r2329Packed 2329 r2329Den 2432 128 35 := @join r2329Packed 2329 r2329Den 2432 64 64 13 22 r2329S2432N64 r2329S2496N64
private theorem r2329S2560N128 : Budget r2329Packed 2329 r2329Den 2560 128 151 := @join r2329Packed 2329 r2329Den 2560 64 64 48 103 r2329S2560N64 r2329S2624N64
private theorem r2329S2304N256 : Budget r2329Packed 2329 r2329Den 2304 256 139 := @join r2329Packed 2329 r2329Den 2304 128 128 104 35 r2329S2304N128 r2329S2432N128
private theorem r2329S2560N148 : Budget r2329Packed 2329 r2329Den 2560 148 152 := @join r2329Packed 2329 r2329Den 2560 128 20 151 1 r2329S2560N128 r2329S2688N20
private theorem r2329S2304N404 : Budget r2329Packed 2329 r2329Den 2304 404 291 := @join r2329Packed 2329 r2329Den 2304 256 148 139 152 r2329S2304N256 r2329S2560N148
theorem r2329Part3 : Budget r2329Packed 2329 r2329Den 2304 404 291 := r2329S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
