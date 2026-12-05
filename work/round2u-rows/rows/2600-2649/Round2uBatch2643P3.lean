import Round2uBatch2643Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2643G144 : Budget r2643Packed 2643 r2643Den 2304 16 1 := by decide +kernel
private theorem r2643G145 : Budget r2643Packed 2643 r2643Den 2320 16 1 := by decide +kernel
private theorem r2643G146 : Budget r2643Packed 2643 r2643Den 2336 16 1 := by decide +kernel
private theorem r2643G147 : Budget r2643Packed 2643 r2643Den 2352 16 1 := by decide +kernel
private theorem r2643G148 : Budget r2643Packed 2643 r2643Den 2368 16 1 := by decide +kernel
private theorem r2643G149 : Budget r2643Packed 2643 r2643Den 2384 16 20 := by decide +kernel
private theorem r2643G150 : Budget r2643Packed 2643 r2643Den 2400 16 21 := by decide +kernel
private theorem r2643G151 : Budget r2643Packed 2643 r2643Den 2416 16 9 := by decide +kernel
private theorem r2643G152 : Budget r2643Packed 2643 r2643Den 2432 16 8 := by decide +kernel
private theorem r2643G153 : Budget r2643Packed 2643 r2643Den 2448 16 11 := by decide +kernel
private theorem r2643G154 : Budget r2643Packed 2643 r2643Den 2464 16 8 := by decide +kernel
private theorem r2643G155 : Budget r2643Packed 2643 r2643Den 2480 16 7 := by decide +kernel
private theorem r2643G156 : Budget r2643Packed 2643 r2643Den 2496 16 14 := by decide +kernel
private theorem r2643G157 : Budget r2643Packed 2643 r2643Den 2512 16 8 := by decide +kernel
private theorem r2643G158 : Budget r2643Packed 2643 r2643Den 2528 16 8 := by decide +kernel
private theorem r2643G159 : Budget r2643Packed 2643 r2643Den 2544 16 12 := by decide +kernel
private theorem r2643G160 : Budget r2643Packed 2643 r2643Den 2560 16 58 := by decide +kernel
private theorem r2643G161 : Budget r2643Packed 2643 r2643Den 2576 16 53 := by decide +kernel
private theorem r2643G162 : Budget r2643Packed 2643 r2643Den 2592 16 74 := by decide +kernel
private theorem r2643G163 : Budget r2643Packed 2643 r2643Den 2608 16 89 := by decide +kernel
private theorem r2643G164 : Budget r2643Packed 2643 r2643Den 2624 16 204 := by decide +kernel
private theorem r2643G165 : Budget r2643Packed 2643 r2643Den 2640 16 68 := by decide +kernel
private theorem r2643G166 : Budget r2643Packed 2643 r2643Den 2656 16 102 := by decide +kernel
private theorem r2643G167 : Budget r2643Packed 2643 r2643Den 2672 16 71 := by decide +kernel
private theorem r2643G168 : Budget r2643Packed 2643 r2643Den 2688 16 2 := by decide +kernel
private theorem r2643G169 : Budget r2643Packed 2643 r2643Den 2704 4 0 := by decide +kernel
private theorem r2643S2304N32 : Budget r2643Packed 2643 r2643Den 2304 32 2 := @join r2643Packed 2643 r2643Den 2304 16 16 1 1 r2643G144 r2643G145
private theorem r2643S2336N32 : Budget r2643Packed 2643 r2643Den 2336 32 2 := @join r2643Packed 2643 r2643Den 2336 16 16 1 1 r2643G146 r2643G147
private theorem r2643S2368N32 : Budget r2643Packed 2643 r2643Den 2368 32 21 := @join r2643Packed 2643 r2643Den 2368 16 16 1 20 r2643G148 r2643G149
private theorem r2643S2400N32 : Budget r2643Packed 2643 r2643Den 2400 32 30 := @join r2643Packed 2643 r2643Den 2400 16 16 21 9 r2643G150 r2643G151
private theorem r2643S2432N32 : Budget r2643Packed 2643 r2643Den 2432 32 19 := @join r2643Packed 2643 r2643Den 2432 16 16 8 11 r2643G152 r2643G153
private theorem r2643S2464N32 : Budget r2643Packed 2643 r2643Den 2464 32 15 := @join r2643Packed 2643 r2643Den 2464 16 16 8 7 r2643G154 r2643G155
private theorem r2643S2496N32 : Budget r2643Packed 2643 r2643Den 2496 32 22 := @join r2643Packed 2643 r2643Den 2496 16 16 14 8 r2643G156 r2643G157
private theorem r2643S2528N32 : Budget r2643Packed 2643 r2643Den 2528 32 20 := @join r2643Packed 2643 r2643Den 2528 16 16 8 12 r2643G158 r2643G159
private theorem r2643S2560N32 : Budget r2643Packed 2643 r2643Den 2560 32 111 := @join r2643Packed 2643 r2643Den 2560 16 16 58 53 r2643G160 r2643G161
private theorem r2643S2592N32 : Budget r2643Packed 2643 r2643Den 2592 32 163 := @join r2643Packed 2643 r2643Den 2592 16 16 74 89 r2643G162 r2643G163
private theorem r2643S2624N32 : Budget r2643Packed 2643 r2643Den 2624 32 272 := @join r2643Packed 2643 r2643Den 2624 16 16 204 68 r2643G164 r2643G165
private theorem r2643S2656N32 : Budget r2643Packed 2643 r2643Den 2656 32 173 := @join r2643Packed 2643 r2643Den 2656 16 16 102 71 r2643G166 r2643G167
private theorem r2643S2688N20 : Budget r2643Packed 2643 r2643Den 2688 20 2 := @join r2643Packed 2643 r2643Den 2688 16 4 2 0 r2643G168 r2643G169
private theorem r2643S2304N64 : Budget r2643Packed 2643 r2643Den 2304 64 4 := @join r2643Packed 2643 r2643Den 2304 32 32 2 2 r2643S2304N32 r2643S2336N32
private theorem r2643S2368N64 : Budget r2643Packed 2643 r2643Den 2368 64 51 := @join r2643Packed 2643 r2643Den 2368 32 32 21 30 r2643S2368N32 r2643S2400N32
private theorem r2643S2432N64 : Budget r2643Packed 2643 r2643Den 2432 64 34 := @join r2643Packed 2643 r2643Den 2432 32 32 19 15 r2643S2432N32 r2643S2464N32
private theorem r2643S2496N64 : Budget r2643Packed 2643 r2643Den 2496 64 42 := @join r2643Packed 2643 r2643Den 2496 32 32 22 20 r2643S2496N32 r2643S2528N32
private theorem r2643S2560N64 : Budget r2643Packed 2643 r2643Den 2560 64 274 := @join r2643Packed 2643 r2643Den 2560 32 32 111 163 r2643S2560N32 r2643S2592N32
private theorem r2643S2624N64 : Budget r2643Packed 2643 r2643Den 2624 64 445 := @join r2643Packed 2643 r2643Den 2624 32 32 272 173 r2643S2624N32 r2643S2656N32
private theorem r2643S2304N128 : Budget r2643Packed 2643 r2643Den 2304 128 55 := @join r2643Packed 2643 r2643Den 2304 64 64 4 51 r2643S2304N64 r2643S2368N64
private theorem r2643S2432N128 : Budget r2643Packed 2643 r2643Den 2432 128 76 := @join r2643Packed 2643 r2643Den 2432 64 64 34 42 r2643S2432N64 r2643S2496N64
private theorem r2643S2560N128 : Budget r2643Packed 2643 r2643Den 2560 128 719 := @join r2643Packed 2643 r2643Den 2560 64 64 274 445 r2643S2560N64 r2643S2624N64
private theorem r2643S2304N256 : Budget r2643Packed 2643 r2643Den 2304 256 131 := @join r2643Packed 2643 r2643Den 2304 128 128 55 76 r2643S2304N128 r2643S2432N128
private theorem r2643S2560N148 : Budget r2643Packed 2643 r2643Den 2560 148 721 := @join r2643Packed 2643 r2643Den 2560 128 20 719 2 r2643S2560N128 r2643S2688N20
private theorem r2643S2304N404 : Budget r2643Packed 2643 r2643Den 2304 404 852 := @join r2643Packed 2643 r2643Den 2304 256 148 131 721 r2643S2304N256 r2643S2560N148
theorem r2643Part3 : Budget r2643Packed 2643 r2643Den 2304 404 852 := r2643S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
