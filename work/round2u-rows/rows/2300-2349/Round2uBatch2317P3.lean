import Round2uBatch2317Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2317G144 : Budget r2317Packed 2317 r2317Den 2304 16 14 := by decide +kernel
private theorem r2317G145 : Budget r2317Packed 2317 r2317Den 2320 16 30 := by decide +kernel
private theorem r2317G146 : Budget r2317Packed 2317 r2317Den 2336 16 24 := by decide +kernel
private theorem r2317G147 : Budget r2317Packed 2317 r2317Den 2352 16 12 := by decide +kernel
private theorem r2317G148 : Budget r2317Packed 2317 r2317Den 2368 16 8 := by decide +kernel
private theorem r2317G149 : Budget r2317Packed 2317 r2317Den 2384 16 5 := by decide +kernel
private theorem r2317G150 : Budget r2317Packed 2317 r2317Den 2400 16 3 := by decide +kernel
private theorem r2317G151 : Budget r2317Packed 2317 r2317Den 2416 16 3 := by decide +kernel
private theorem r2317G152 : Budget r2317Packed 2317 r2317Den 2432 16 4 := by decide +kernel
private theorem r2317G153 : Budget r2317Packed 2317 r2317Den 2448 16 2 := by decide +kernel
private theorem r2317G154 : Budget r2317Packed 2317 r2317Den 2464 16 3 := by decide +kernel
private theorem r2317G155 : Budget r2317Packed 2317 r2317Den 2480 16 2 := by decide +kernel
private theorem r2317G156 : Budget r2317Packed 2317 r2317Den 2496 16 3 := by decide +kernel
private theorem r2317G157 : Budget r2317Packed 2317 r2317Den 2512 16 3 := by decide +kernel
private theorem r2317G158 : Budget r2317Packed 2317 r2317Den 2528 16 2 := by decide +kernel
private theorem r2317G159 : Budget r2317Packed 2317 r2317Den 2544 16 6 := by decide +kernel
private theorem r2317G160 : Budget r2317Packed 2317 r2317Den 2560 16 6 := by decide +kernel
private theorem r2317G161 : Budget r2317Packed 2317 r2317Den 2576 16 8 := by decide +kernel
private theorem r2317G162 : Budget r2317Packed 2317 r2317Den 2592 16 8 := by decide +kernel
private theorem r2317G163 : Budget r2317Packed 2317 r2317Den 2608 16 7 := by decide +kernel
private theorem r2317G164 : Budget r2317Packed 2317 r2317Den 2624 16 10 := by decide +kernel
private theorem r2317G165 : Budget r2317Packed 2317 r2317Den 2640 16 20 := by decide +kernel
private theorem r2317G166 : Budget r2317Packed 2317 r2317Den 2656 16 15 := by decide +kernel
private theorem r2317G167 : Budget r2317Packed 2317 r2317Den 2672 16 22 := by decide +kernel
private theorem r2317G168 : Budget r2317Packed 2317 r2317Den 2688 16 1 := by decide +kernel
private theorem r2317G169 : Budget r2317Packed 2317 r2317Den 2704 4 0 := by decide +kernel
private theorem r2317S2304N32 : Budget r2317Packed 2317 r2317Den 2304 32 44 := @join r2317Packed 2317 r2317Den 2304 16 16 14 30 r2317G144 r2317G145
private theorem r2317S2336N32 : Budget r2317Packed 2317 r2317Den 2336 32 36 := @join r2317Packed 2317 r2317Den 2336 16 16 24 12 r2317G146 r2317G147
private theorem r2317S2368N32 : Budget r2317Packed 2317 r2317Den 2368 32 13 := @join r2317Packed 2317 r2317Den 2368 16 16 8 5 r2317G148 r2317G149
private theorem r2317S2400N32 : Budget r2317Packed 2317 r2317Den 2400 32 6 := @join r2317Packed 2317 r2317Den 2400 16 16 3 3 r2317G150 r2317G151
private theorem r2317S2432N32 : Budget r2317Packed 2317 r2317Den 2432 32 6 := @join r2317Packed 2317 r2317Den 2432 16 16 4 2 r2317G152 r2317G153
private theorem r2317S2464N32 : Budget r2317Packed 2317 r2317Den 2464 32 5 := @join r2317Packed 2317 r2317Den 2464 16 16 3 2 r2317G154 r2317G155
private theorem r2317S2496N32 : Budget r2317Packed 2317 r2317Den 2496 32 6 := @join r2317Packed 2317 r2317Den 2496 16 16 3 3 r2317G156 r2317G157
private theorem r2317S2528N32 : Budget r2317Packed 2317 r2317Den 2528 32 8 := @join r2317Packed 2317 r2317Den 2528 16 16 2 6 r2317G158 r2317G159
private theorem r2317S2560N32 : Budget r2317Packed 2317 r2317Den 2560 32 14 := @join r2317Packed 2317 r2317Den 2560 16 16 6 8 r2317G160 r2317G161
private theorem r2317S2592N32 : Budget r2317Packed 2317 r2317Den 2592 32 15 := @join r2317Packed 2317 r2317Den 2592 16 16 8 7 r2317G162 r2317G163
private theorem r2317S2624N32 : Budget r2317Packed 2317 r2317Den 2624 32 30 := @join r2317Packed 2317 r2317Den 2624 16 16 10 20 r2317G164 r2317G165
private theorem r2317S2656N32 : Budget r2317Packed 2317 r2317Den 2656 32 37 := @join r2317Packed 2317 r2317Den 2656 16 16 15 22 r2317G166 r2317G167
private theorem r2317S2688N20 : Budget r2317Packed 2317 r2317Den 2688 20 1 := @join r2317Packed 2317 r2317Den 2688 16 4 1 0 r2317G168 r2317G169
private theorem r2317S2304N64 : Budget r2317Packed 2317 r2317Den 2304 64 80 := @join r2317Packed 2317 r2317Den 2304 32 32 44 36 r2317S2304N32 r2317S2336N32
private theorem r2317S2368N64 : Budget r2317Packed 2317 r2317Den 2368 64 19 := @join r2317Packed 2317 r2317Den 2368 32 32 13 6 r2317S2368N32 r2317S2400N32
private theorem r2317S2432N64 : Budget r2317Packed 2317 r2317Den 2432 64 11 := @join r2317Packed 2317 r2317Den 2432 32 32 6 5 r2317S2432N32 r2317S2464N32
private theorem r2317S2496N64 : Budget r2317Packed 2317 r2317Den 2496 64 14 := @join r2317Packed 2317 r2317Den 2496 32 32 6 8 r2317S2496N32 r2317S2528N32
private theorem r2317S2560N64 : Budget r2317Packed 2317 r2317Den 2560 64 29 := @join r2317Packed 2317 r2317Den 2560 32 32 14 15 r2317S2560N32 r2317S2592N32
private theorem r2317S2624N64 : Budget r2317Packed 2317 r2317Den 2624 64 67 := @join r2317Packed 2317 r2317Den 2624 32 32 30 37 r2317S2624N32 r2317S2656N32
private theorem r2317S2304N128 : Budget r2317Packed 2317 r2317Den 2304 128 99 := @join r2317Packed 2317 r2317Den 2304 64 64 80 19 r2317S2304N64 r2317S2368N64
private theorem r2317S2432N128 : Budget r2317Packed 2317 r2317Den 2432 128 25 := @join r2317Packed 2317 r2317Den 2432 64 64 11 14 r2317S2432N64 r2317S2496N64
private theorem r2317S2560N128 : Budget r2317Packed 2317 r2317Den 2560 128 96 := @join r2317Packed 2317 r2317Den 2560 64 64 29 67 r2317S2560N64 r2317S2624N64
private theorem r2317S2304N256 : Budget r2317Packed 2317 r2317Den 2304 256 124 := @join r2317Packed 2317 r2317Den 2304 128 128 99 25 r2317S2304N128 r2317S2432N128
private theorem r2317S2560N148 : Budget r2317Packed 2317 r2317Den 2560 148 97 := @join r2317Packed 2317 r2317Den 2560 128 20 96 1 r2317S2560N128 r2317S2688N20
private theorem r2317S2304N404 : Budget r2317Packed 2317 r2317Den 2304 404 221 := @join r2317Packed 2317 r2317Den 2304 256 148 124 97 r2317S2304N256 r2317S2560N148
theorem r2317Part3 : Budget r2317Packed 2317 r2317Den 2304 404 221 := r2317S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
