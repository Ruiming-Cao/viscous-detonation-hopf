import Round2uBatch2281Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2281G144 : Budget r2281Packed 2281 r2281Den 2304 16 11 := by decide +kernel
private theorem r2281G145 : Budget r2281Packed 2281 r2281Den 2320 16 9 := by decide +kernel
private theorem r2281G146 : Budget r2281Packed 2281 r2281Den 2336 16 5 := by decide +kernel
private theorem r2281G147 : Budget r2281Packed 2281 r2281Den 2352 16 5 := by decide +kernel
private theorem r2281G148 : Budget r2281Packed 2281 r2281Den 2368 16 2 := by decide +kernel
private theorem r2281G149 : Budget r2281Packed 2281 r2281Den 2384 16 2 := by decide +kernel
private theorem r2281G150 : Budget r2281Packed 2281 r2281Den 2400 16 2 := by decide +kernel
private theorem r2281G151 : Budget r2281Packed 2281 r2281Den 2416 16 1 := by decide +kernel
private theorem r2281G152 : Budget r2281Packed 2281 r2281Den 2432 16 1 := by decide +kernel
private theorem r2281G153 : Budget r2281Packed 2281 r2281Den 2448 16 1 := by decide +kernel
private theorem r2281G154 : Budget r2281Packed 2281 r2281Den 2464 16 2 := by decide +kernel
private theorem r2281G155 : Budget r2281Packed 2281 r2281Den 2480 16 1 := by decide +kernel
private theorem r2281G156 : Budget r2281Packed 2281 r2281Den 2496 16 1 := by decide +kernel
private theorem r2281G157 : Budget r2281Packed 2281 r2281Den 2512 16 1 := by decide +kernel
private theorem r2281G158 : Budget r2281Packed 2281 r2281Den 2528 16 1 := by decide +kernel
private theorem r2281G159 : Budget r2281Packed 2281 r2281Den 2544 16 3 := by decide +kernel
private theorem r2281G160 : Budget r2281Packed 2281 r2281Den 2560 16 3 := by decide +kernel
private theorem r2281G161 : Budget r2281Packed 2281 r2281Den 2576 16 3 := by decide +kernel
private theorem r2281G162 : Budget r2281Packed 2281 r2281Den 2592 16 2 := by decide +kernel
private theorem r2281G163 : Budget r2281Packed 2281 r2281Den 2608 16 7 := by decide +kernel
private theorem r2281G164 : Budget r2281Packed 2281 r2281Den 2624 16 4 := by decide +kernel
private theorem r2281G165 : Budget r2281Packed 2281 r2281Den 2640 16 7 := by decide +kernel
private theorem r2281G166 : Budget r2281Packed 2281 r2281Den 2656 16 13 := by decide +kernel
private theorem r2281G167 : Budget r2281Packed 2281 r2281Den 2672 16 8 := by decide +kernel
private theorem r2281G168 : Budget r2281Packed 2281 r2281Den 2688 16 1 := by decide +kernel
private theorem r2281G169 : Budget r2281Packed 2281 r2281Den 2704 4 0 := by decide +kernel
private theorem r2281S2304N32 : Budget r2281Packed 2281 r2281Den 2304 32 20 := @join r2281Packed 2281 r2281Den 2304 16 16 11 9 r2281G144 r2281G145
private theorem r2281S2336N32 : Budget r2281Packed 2281 r2281Den 2336 32 10 := @join r2281Packed 2281 r2281Den 2336 16 16 5 5 r2281G146 r2281G147
private theorem r2281S2368N32 : Budget r2281Packed 2281 r2281Den 2368 32 4 := @join r2281Packed 2281 r2281Den 2368 16 16 2 2 r2281G148 r2281G149
private theorem r2281S2400N32 : Budget r2281Packed 2281 r2281Den 2400 32 3 := @join r2281Packed 2281 r2281Den 2400 16 16 2 1 r2281G150 r2281G151
private theorem r2281S2432N32 : Budget r2281Packed 2281 r2281Den 2432 32 2 := @join r2281Packed 2281 r2281Den 2432 16 16 1 1 r2281G152 r2281G153
private theorem r2281S2464N32 : Budget r2281Packed 2281 r2281Den 2464 32 3 := @join r2281Packed 2281 r2281Den 2464 16 16 2 1 r2281G154 r2281G155
private theorem r2281S2496N32 : Budget r2281Packed 2281 r2281Den 2496 32 2 := @join r2281Packed 2281 r2281Den 2496 16 16 1 1 r2281G156 r2281G157
private theorem r2281S2528N32 : Budget r2281Packed 2281 r2281Den 2528 32 4 := @join r2281Packed 2281 r2281Den 2528 16 16 1 3 r2281G158 r2281G159
private theorem r2281S2560N32 : Budget r2281Packed 2281 r2281Den 2560 32 6 := @join r2281Packed 2281 r2281Den 2560 16 16 3 3 r2281G160 r2281G161
private theorem r2281S2592N32 : Budget r2281Packed 2281 r2281Den 2592 32 9 := @join r2281Packed 2281 r2281Den 2592 16 16 2 7 r2281G162 r2281G163
private theorem r2281S2624N32 : Budget r2281Packed 2281 r2281Den 2624 32 11 := @join r2281Packed 2281 r2281Den 2624 16 16 4 7 r2281G164 r2281G165
private theorem r2281S2656N32 : Budget r2281Packed 2281 r2281Den 2656 32 21 := @join r2281Packed 2281 r2281Den 2656 16 16 13 8 r2281G166 r2281G167
private theorem r2281S2688N20 : Budget r2281Packed 2281 r2281Den 2688 20 1 := @join r2281Packed 2281 r2281Den 2688 16 4 1 0 r2281G168 r2281G169
private theorem r2281S2304N64 : Budget r2281Packed 2281 r2281Den 2304 64 30 := @join r2281Packed 2281 r2281Den 2304 32 32 20 10 r2281S2304N32 r2281S2336N32
private theorem r2281S2368N64 : Budget r2281Packed 2281 r2281Den 2368 64 7 := @join r2281Packed 2281 r2281Den 2368 32 32 4 3 r2281S2368N32 r2281S2400N32
private theorem r2281S2432N64 : Budget r2281Packed 2281 r2281Den 2432 64 5 := @join r2281Packed 2281 r2281Den 2432 32 32 2 3 r2281S2432N32 r2281S2464N32
private theorem r2281S2496N64 : Budget r2281Packed 2281 r2281Den 2496 64 6 := @join r2281Packed 2281 r2281Den 2496 32 32 2 4 r2281S2496N32 r2281S2528N32
private theorem r2281S2560N64 : Budget r2281Packed 2281 r2281Den 2560 64 15 := @join r2281Packed 2281 r2281Den 2560 32 32 6 9 r2281S2560N32 r2281S2592N32
private theorem r2281S2624N64 : Budget r2281Packed 2281 r2281Den 2624 64 32 := @join r2281Packed 2281 r2281Den 2624 32 32 11 21 r2281S2624N32 r2281S2656N32
private theorem r2281S2304N128 : Budget r2281Packed 2281 r2281Den 2304 128 37 := @join r2281Packed 2281 r2281Den 2304 64 64 30 7 r2281S2304N64 r2281S2368N64
private theorem r2281S2432N128 : Budget r2281Packed 2281 r2281Den 2432 128 11 := @join r2281Packed 2281 r2281Den 2432 64 64 5 6 r2281S2432N64 r2281S2496N64
private theorem r2281S2560N128 : Budget r2281Packed 2281 r2281Den 2560 128 47 := @join r2281Packed 2281 r2281Den 2560 64 64 15 32 r2281S2560N64 r2281S2624N64
private theorem r2281S2304N256 : Budget r2281Packed 2281 r2281Den 2304 256 48 := @join r2281Packed 2281 r2281Den 2304 128 128 37 11 r2281S2304N128 r2281S2432N128
private theorem r2281S2560N148 : Budget r2281Packed 2281 r2281Den 2560 148 48 := @join r2281Packed 2281 r2281Den 2560 128 20 47 1 r2281S2560N128 r2281S2688N20
private theorem r2281S2304N404 : Budget r2281Packed 2281 r2281Den 2304 404 96 := @join r2281Packed 2281 r2281Den 2304 256 148 48 48 r2281S2304N256 r2281S2560N148
theorem r2281Part3 : Budget r2281Packed 2281 r2281Den 2304 404 96 := r2281S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
