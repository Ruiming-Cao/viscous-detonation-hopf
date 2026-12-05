import Round2uBatch1505Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1505G144 : Budget r1505Packed 1505 r1505Den 2304 16 1 := by decide +kernel
private theorem r1505G145 : Budget r1505Packed 1505 r1505Den 2320 16 1 := by decide +kernel
private theorem r1505G146 : Budget r1505Packed 1505 r1505Den 2336 16 1 := by decide +kernel
private theorem r1505G147 : Budget r1505Packed 1505 r1505Den 2352 16 1 := by decide +kernel
private theorem r1505G148 : Budget r1505Packed 1505 r1505Den 2368 16 1 := by decide +kernel
private theorem r1505G149 : Budget r1505Packed 1505 r1505Den 2384 16 1 := by decide +kernel
private theorem r1505G150 : Budget r1505Packed 1505 r1505Den 2400 16 1 := by decide +kernel
private theorem r1505G151 : Budget r1505Packed 1505 r1505Den 2416 16 1 := by decide +kernel
private theorem r1505G152 : Budget r1505Packed 1505 r1505Den 2432 16 1 := by decide +kernel
private theorem r1505G153 : Budget r1505Packed 1505 r1505Den 2448 16 1 := by decide +kernel
private theorem r1505G154 : Budget r1505Packed 1505 r1505Den 2464 16 1 := by decide +kernel
private theorem r1505G155 : Budget r1505Packed 1505 r1505Den 2480 16 1 := by decide +kernel
private theorem r1505G156 : Budget r1505Packed 1505 r1505Den 2496 16 1 := by decide +kernel
private theorem r1505G157 : Budget r1505Packed 1505 r1505Den 2512 16 1 := by decide +kernel
private theorem r1505G158 : Budget r1505Packed 1505 r1505Den 2528 16 1 := by decide +kernel
private theorem r1505G159 : Budget r1505Packed 1505 r1505Den 2544 16 1 := by decide +kernel
private theorem r1505G160 : Budget r1505Packed 1505 r1505Den 2560 16 1 := by decide +kernel
private theorem r1505G161 : Budget r1505Packed 1505 r1505Den 2576 16 1 := by decide +kernel
private theorem r1505G162 : Budget r1505Packed 1505 r1505Den 2592 16 1 := by decide +kernel
private theorem r1505G163 : Budget r1505Packed 1505 r1505Den 2608 16 1 := by decide +kernel
private theorem r1505G164 : Budget r1505Packed 1505 r1505Den 2624 16 1 := by decide +kernel
private theorem r1505G165 : Budget r1505Packed 1505 r1505Den 2640 16 1 := by decide +kernel
private theorem r1505G166 : Budget r1505Packed 1505 r1505Den 2656 16 1 := by decide +kernel
private theorem r1505G167 : Budget r1505Packed 1505 r1505Den 2672 16 1 := by decide +kernel
private theorem r1505G168 : Budget r1505Packed 1505 r1505Den 2688 16 1 := by decide +kernel
private theorem r1505G169 : Budget r1505Packed 1505 r1505Den 2704 4 0 := by decide +kernel
private theorem r1505S2304N32 : Budget r1505Packed 1505 r1505Den 2304 32 2 := @join r1505Packed 1505 r1505Den 2304 16 16 1 1 r1505G144 r1505G145
private theorem r1505S2336N32 : Budget r1505Packed 1505 r1505Den 2336 32 2 := @join r1505Packed 1505 r1505Den 2336 16 16 1 1 r1505G146 r1505G147
private theorem r1505S2368N32 : Budget r1505Packed 1505 r1505Den 2368 32 2 := @join r1505Packed 1505 r1505Den 2368 16 16 1 1 r1505G148 r1505G149
private theorem r1505S2400N32 : Budget r1505Packed 1505 r1505Den 2400 32 2 := @join r1505Packed 1505 r1505Den 2400 16 16 1 1 r1505G150 r1505G151
private theorem r1505S2432N32 : Budget r1505Packed 1505 r1505Den 2432 32 2 := @join r1505Packed 1505 r1505Den 2432 16 16 1 1 r1505G152 r1505G153
private theorem r1505S2464N32 : Budget r1505Packed 1505 r1505Den 2464 32 2 := @join r1505Packed 1505 r1505Den 2464 16 16 1 1 r1505G154 r1505G155
private theorem r1505S2496N32 : Budget r1505Packed 1505 r1505Den 2496 32 2 := @join r1505Packed 1505 r1505Den 2496 16 16 1 1 r1505G156 r1505G157
private theorem r1505S2528N32 : Budget r1505Packed 1505 r1505Den 2528 32 2 := @join r1505Packed 1505 r1505Den 2528 16 16 1 1 r1505G158 r1505G159
private theorem r1505S2560N32 : Budget r1505Packed 1505 r1505Den 2560 32 2 := @join r1505Packed 1505 r1505Den 2560 16 16 1 1 r1505G160 r1505G161
private theorem r1505S2592N32 : Budget r1505Packed 1505 r1505Den 2592 32 2 := @join r1505Packed 1505 r1505Den 2592 16 16 1 1 r1505G162 r1505G163
private theorem r1505S2624N32 : Budget r1505Packed 1505 r1505Den 2624 32 2 := @join r1505Packed 1505 r1505Den 2624 16 16 1 1 r1505G164 r1505G165
private theorem r1505S2656N32 : Budget r1505Packed 1505 r1505Den 2656 32 2 := @join r1505Packed 1505 r1505Den 2656 16 16 1 1 r1505G166 r1505G167
private theorem r1505S2688N20 : Budget r1505Packed 1505 r1505Den 2688 20 1 := @join r1505Packed 1505 r1505Den 2688 16 4 1 0 r1505G168 r1505G169
private theorem r1505S2304N64 : Budget r1505Packed 1505 r1505Den 2304 64 4 := @join r1505Packed 1505 r1505Den 2304 32 32 2 2 r1505S2304N32 r1505S2336N32
private theorem r1505S2368N64 : Budget r1505Packed 1505 r1505Den 2368 64 4 := @join r1505Packed 1505 r1505Den 2368 32 32 2 2 r1505S2368N32 r1505S2400N32
private theorem r1505S2432N64 : Budget r1505Packed 1505 r1505Den 2432 64 4 := @join r1505Packed 1505 r1505Den 2432 32 32 2 2 r1505S2432N32 r1505S2464N32
private theorem r1505S2496N64 : Budget r1505Packed 1505 r1505Den 2496 64 4 := @join r1505Packed 1505 r1505Den 2496 32 32 2 2 r1505S2496N32 r1505S2528N32
private theorem r1505S2560N64 : Budget r1505Packed 1505 r1505Den 2560 64 4 := @join r1505Packed 1505 r1505Den 2560 32 32 2 2 r1505S2560N32 r1505S2592N32
private theorem r1505S2624N64 : Budget r1505Packed 1505 r1505Den 2624 64 4 := @join r1505Packed 1505 r1505Den 2624 32 32 2 2 r1505S2624N32 r1505S2656N32
private theorem r1505S2304N128 : Budget r1505Packed 1505 r1505Den 2304 128 8 := @join r1505Packed 1505 r1505Den 2304 64 64 4 4 r1505S2304N64 r1505S2368N64
private theorem r1505S2432N128 : Budget r1505Packed 1505 r1505Den 2432 128 8 := @join r1505Packed 1505 r1505Den 2432 64 64 4 4 r1505S2432N64 r1505S2496N64
private theorem r1505S2560N128 : Budget r1505Packed 1505 r1505Den 2560 128 8 := @join r1505Packed 1505 r1505Den 2560 64 64 4 4 r1505S2560N64 r1505S2624N64
private theorem r1505S2304N256 : Budget r1505Packed 1505 r1505Den 2304 256 16 := @join r1505Packed 1505 r1505Den 2304 128 128 8 8 r1505S2304N128 r1505S2432N128
private theorem r1505S2560N148 : Budget r1505Packed 1505 r1505Den 2560 148 9 := @join r1505Packed 1505 r1505Den 2560 128 20 8 1 r1505S2560N128 r1505S2688N20
private theorem r1505S2304N404 : Budget r1505Packed 1505 r1505Den 2304 404 25 := @join r1505Packed 1505 r1505Den 2304 256 148 16 9 r1505S2304N256 r1505S2560N148
theorem r1505Part3 : Budget r1505Packed 1505 r1505Den 2304 404 25 := r1505S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
